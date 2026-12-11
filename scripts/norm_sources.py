"""Pinned source locations and the explicit dated evidence used by the offline compiler."""
from dataclasses import dataclass
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path
import re

from dated_references import day_key, recorded_windows
from parsers import (HEADING_RE, ITEM_RE, SUBITEM_RE, article_parts, extract_refs_for_corpus,
                     parse_cn_numeral, parse_single_markdown, parse_unnumbered_reply)

ROOT = Path(__file__).resolve().parents[1]


class Rejection(ValueError):
    def __init__(self, code, field):
        super().__init__(f"{field}: {code}")
        self.code = code
        self.field = field


@dataclass(frozen=True)
class Position:
    corpus: str
    digest: str
    article: int
    suffix: int
    path: tuple[int, ...]


def indexed_excerpts(article, raw, lines, offsets):
    """Index literal source spans, including the original whitespace between lines.
    Exclude headings and anything the skeleton parser skipped from quoted spans."""
    spans = {}

    def add(path, start, stop):
        out = spans.setdefault(path, [])
        if out and raw[out[-1][1]:start].isspace():
            out[-1] = (out[-1][0], stop)
        else:
            out.append((start, stop))

    for para in article.paragraphs:
        lineno = para.line_no - 1
        paragraph = (para.para_no,)
        blocks = [(paragraph, para.text)]
        for item in para.items:
            label = ITEM_RE.match(item)
            blocks.append((paragraph + (parse_cn_numeral(label[1]),), item))
        for parent, block in blocks:
            path = parent
            for segment in block.splitlines():
                while lineno < len(lines) and not lines[lineno].strip():
                    lineno += 1
                # A new section heading ends the preceding paragraph. Older
                # skeletons may attach the following subtitle to it as an item.
                if (lineno < len(lines) and lineno + 1 != para.line_no
                        and HEADING_RE.match(lines[lineno].strip())):
                    break
                if lineno >= len(lines) or not lines[lineno].rstrip().endswith(segment):
                    raise ValueError(f"Unmapped official text at {article.source_file}:{lineno + 1}")
                start = offsets[lineno] + lines[lineno].rindex(segment)
                stop = start + len(segment)
                sub = SUBITEM_RE.match(segment)
                if sub and len(parent) == 2:
                    path = parent + (int(re.search(r"\d+", sub[0])[0]),)
                for length in range(len(path) + 1):
                    add(path[:length], start, stop)
                lineno += 1
    return spans


class CorpusIndex:
    def __init__(self, root=ROOT):
        manifest = json.loads((root / "corpus/manifest.json").read_text(encoding="utf-8"))
        events = json.loads((root / "corpus/edition_events.json").read_text(encoding="utf-8"))
        current = manifest["corpora"]
        entries = current + manifest.get("historical_editions", [])
        self.meta = {entry["id"]: entry for entry in entries}
        if len(self.meta) != len(entries):
            raise ValueError("Duplicate corpus id")
        self.raw = {}
        self.articles = {}
        self.parsed = {}
        self.line_data = {}
        for law, entry in self.meta.items():
            path = root / entry["local_file"]
            data = path.read_bytes()
            if sha256(data).hexdigest() != entry["sha256"]:
                raise ValueError(f"Corpus digest mismatch: {law}")
            raw = self.raw[law] = data.decode("utf-8")
            lines = raw.splitlines(keepends=True)
            offset = 0
            offsets = []
            for line in lines:
                offsets.append(offset)
                offset += len(line)
            self.line_data[law] = lines, offsets
            parser = {"single_md": parse_single_markdown, "unnumbered_reply": parse_unnumbered_reply}
            kind = entry.get("format", "single_md")
            if kind not in parser:
                raise ValueError(f"Unsupported pinned corpus format: {kind}")
            articles = parser[kind](law, path, entry["local_file"])
            self.parsed[law] = {a.article_no: a for a in articles}
            for art in articles:
                key = (law, *article_parts(art.article_no))
                if key in self.articles:
                    raise ValueError(f"Ambiguous article: {key}")
                self.articles[key] = art

        statutes = {entry["id"]: self.parsed[entry["id"]] for entry in current}
        repeals = [{"law_id": entry["id"], **row} for entry in current
                   for row in entry.get("repealed_paragraphs", [])]
        refs = [ref for ref in extract_refs_for_corpus(statutes) if ref.resolved and not ref.is_external]
        self.windows, _ = recorded_windows(current, statutes, repeals, refs)
        # Only editions in the repository's edition history can supply an edition
        # window. No inheritance across a registered local repeal.
        self.editions = {}
        ids = {e["id"] for e in entries if "historical_edition_of" in e}
        ids.update(e["historical_edition_of"] for e in entries if "historical_edition_of" in e)
        ends = {}
        for event in events:
            ids.update(event["new_editions"])
            ids.update(event["old_editions"])
            for law in event["old_editions"]:
                if law in ends:
                    raise ValueError(f"Multiple end dates for {law}")
                ends[law] = day_key(event["effective"])
        for law in ids:
            if not self.meta[law].get("repealed_paragraphs"):
                self.editions[law] = (day_key(self.meta[law]["effective_date"]), ends.get(law))

    @lru_cache(maxsize=256)
    def excerpts(self, key):
        law = key[0]
        return indexed_excerpts(self.articles[key], self.raw[law], *self.line_data[law])

    def locate(self, p, field):
        if p.corpus not in self.meta:
            raise Rejection("unknown_corpus", field)
        if self.meta[p.corpus]["sha256"] != p.digest:
            raise Rejection("wrong_snapshot", field)
        key = (p.corpus, p.article, p.suffix)
        if key not in self.articles or p.path not in self.excerpts(key):
            raise Rejection("missing_path", field)
        return self.excerpts(key)[p.path]

    def evidence(self, p, day, field):
        key = (p.corpus, p.article, p.suffix)
        window = self.windows.get((*key, p.path[0] if p.path else 0)) if len(p.path) <= 1 else None
        basis = "provision"
        if window is None:
            window = self.editions.get(p.corpus)
            basis = "edition"
        if window is None:
            raise Rejection("unknown_validity", field)
        start, end = window
        if day < start:
            raise Rejection("not_yet_effective", field)
        if end is not None and day >= end:
            raise Rejection("no_longer_effective", field)
        return basis
