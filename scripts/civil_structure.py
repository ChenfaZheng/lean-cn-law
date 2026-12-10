"""Resolve the Civil Code's numbered book, chapter and section citations."""
import re
from pathlib import Path

from parsers import Article, CIVIL_CODE_BOOK_RANGES, NUMERAL, parse_cn_numeral

HEADING = re.compile(rf"^#+\s*第({NUMERAL})(分编|编|章|节)\s")
UNIT = rf"第{NUMERAL}[编章节]"
CITATION = re.compile(rf"(本法|本编|本章|民法典》?)((?:{UNIT})+(?:[、和至](?:{UNIT})+)*)")
PART = re.compile(rf"第({NUMERAL})([编章节])")


def structural_references(root: Path, books: dict[str, list[Article]]) -> list[dict]:
    """A target range identifies a printed division, not every rule relevant to a case."""
    ids = sorted(CIVIL_CODE_BOOK_RANGES, key=lambda i: CIVIL_CODE_BOOK_RANGES[i][0])
    # Chapters are numbered across sub-books within a Civil Code book.
    spans = {}
    source_paths = {}
    for book, key in enumerate(ids, start=1):
        articles = books[key]
        first, last = CIVIL_CODE_BOOK_RANGES[key]
        if [a.article_no for a in articles] != list(range(first, last + 1)):
            raise ValueError(f"Incomplete book: {key} ({first}–{last})")
        lines = (root / articles[0].source_file).read_text(encoding="utf-8").splitlines()
        cursor = lines.index("<!-- INFO END -->") + 1
        path = (book,)
        for article in articles:
            for line in lines[cursor:article.line_no - 1]:
                heading = HEADING.match(line)
                if heading:
                    number, unit = parse_cn_numeral(heading[1]), heading[2]
                    if unit == "章":
                        path = (book, number)
                    elif unit == "节":
                        if len(path) < 2:
                            raise ValueError(f"Section before chapter: {key} {line}")
                        path = (*path[:2], number)
                    else:
                        path = (book,)
            cursor = article.line_no
            source_paths[article.article_no] = path
            for depth in range(1, len(path) + 1):
                division = path[:depth]
                if division in spans:
                    if article.article_no != spans[division][1] + 1:
                        raise ValueError(f"Non-contiguous statutory division: {division}")
                    spans[division][1] = article.article_no
                else:
                    spans[division] = [article.article_no, article.article_no]

    refs = []
    current_file = None
    for key in [*ids, *sorted(books.keys() - set(ids))]:
        articles = books[key]
        for index, article in enumerate(articles):
            path = root / article.source_file
            if path != current_file:
                current_file = path
                printed = path.read_text(encoding="utf-8").splitlines()
            end = len(printed) + 1
            if index + 1 < len(articles) and articles[index + 1].source_file == article.source_file:
                end = articles[index + 1].line_no
            for para, after in zip(article.paragraphs, [p.line_no for p in article.paragraphs[1:]] + [end]):
                citations = ((n, m) for n in range(para.line_no, after) for m in CITATION.finditer(printed[n - 1]))
                for occurrence, (line_number, cite) in enumerate(citations, start=1):
                    scope, wording = cite.groups()
                    if scope.startswith("民法典"):
                        base = ()
                    elif key in ids:
                        here = source_paths[article.article_no]
                        base = {"本法": (), "本编": here[:1], "本章": here[:2]}[scope]
                    else:
                        continue  # "本法" in a different law refers to that law.
                    for target in division_paths(base, wording):
                        if target not in spans:
                            raise ValueError(f"Missing division at {key} Article {article.article_no}: {cite[0]}")
                        refs.append({
                            "source_corpus": key, "source_article": article.article_no,
                            "source_paragraph": para.para_no, "source_line": line_number,
                            "occurrence_in_paragraph": occurrence, "citation": cite[0],
                            "target_corpus": ids[target[0] - 1], "division": list(target),
                            "article_range": spans[target],
                        })
    return refs


def division_paths(base: tuple, wording: str):
    """Within a chain a shortened reference inherits the last common parent."""
    depth = {"编": 1, "章": 2, "节": 3}
    previous = base
    for match in re.finditer(rf"([、和至]?)((?:{UNIT})+)", wording):
        joiner, branch = match.groups()
        units = PART.findall(branch)
        parent_depth = depth[units[0][1]] - 1
        path = previous[:parent_depth] if joiner else base
        for numeral, unit in units:
            if len(path) + 1 != depth[unit]:
                raise ValueError(f"Unresolved hierarchy: {wording}")
            path += (parse_cn_numeral(numeral),)
        if joiner == "至":
            if previous[:-1] != path[:-1] or path[-1] < previous[-1]:
                raise ValueError(f"Invalid statutory division range: {wording}")
            for index in range(previous[-1] + 1, path[-1] + 1):
                yield (*path[:-1], index)
        else:
            yield path
        previous = path
