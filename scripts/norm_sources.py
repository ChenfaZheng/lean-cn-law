"""Pinned source locations and the explicit dated evidence used by the offline compiler."""
from dataclasses import dataclass
from functools import lru_cache
from hashlib import sha256
import json
from pathlib import Path
import re

from dated_references import collect_dated_reference_data, collect_repeal_rows
from parsers import (HEADING_RE, ITEM_RE, SUBITEM_RE, article_parts,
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
            blocks.append((paragraph + (parse_cn_numeral(label[1] or label[2]),), item))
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

        archived = manifest.get("historical_editions", [])
        repeal_rows, _ = collect_repeal_rows(entries, self.parsed, {row["id"] for row in current})
        _, _, self.windows = collect_dated_reference_data(
            current, self.parsed, repeal_rows, [], historical_editions=archived, edition_events=events,
        )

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

    def check_quote(self, p, quote, day):
        spans = self.locate(p, "source")
        article_key = (p.corpus, p.article, p.suffix)
        article_spans = self.excerpts(article_key)
        inactive_spans = [
            (start, stop)
            for (corpus, rank, article, suffix, path), (begins, ends) in self.windows.items()
            if rank == 1 and (corpus, article, suffix) == article_key
            and path[:len(p.path)] == p.path and len(path) > len(p.path)
            and (day < begins or (ends is not None and ends[0] <= day))
            for start, stop in article_spans.get(path, [])
        ]
        raw = self.raw[p.corpus]
        found_in_inactive_text = False
        for first, last in spans:
            offset = raw.find(quote, first, last)
            while offset != -1:
                if not any(offset < stop and start < offset + len(quote) for start, stop in inactive_spans):
                    return
                found_in_inactive_text = True
                offset = raw.find(quote, offset + 1, last)
        code = "quote_overlaps_inactive_text" if found_in_inactive_text else "quote_mismatch"
        raise Rejection(code, "quote")

    def evidence(self, p, day, field):
        window = self.windows.get((p.corpus, 0, 0, 0, ()))
        basis = "edition"
        for length in range(len(p.path), -1, -1):
            override = self.windows.get((p.corpus, 1, p.article, p.suffix, p.path[:length]))
            if override is not None:
                window = override
                basis = "provision"
                break
        if window is None:
            raise Rejection("unknown_validity", field)
        start, ending = window
        if day < start:
            raise Rejection("not_yet_effective", field)
        if ending is not None and day >= ending[0]:
            raise Rejection("no_longer_effective", field)
        return basis
