"""Pinned Supreme People's Court texts selected in issue #3."""
from __future__ import annotations

import json
from pathlib import Path

from court_sources import OfficialSource


def _entries() -> list[dict]:
    path = Path(__file__).with_name("civil_source_specs.json")
    return json.loads(path.read_text(encoding="utf-8"))


def civil_specs(spec_class):
    """Use the shared CorpusSpec without introducing a circular import."""
    return [
        spec_class(
            id=entry["id"],
            local_file=f'{entry["id"]}.md',
            lawrefbook_path="",
            china_law_path="",
            title_zh=entry["title_zh"],
            title_en=entry["title_en"],
            norm_level="judicialInterpretation",
            enacted_date=entry["enacted_date"],
            amended_date=entry["amended_date"],
            effective_date=entry["effective_date"],
            expected_start_article=1,
            document_number=entry["document_number"],
            official_source=OfficialSource(**entry["official_source"]),
        )
        for entry in _entries()
    ]


def civil_modules() -> dict[str, str]:
    return {item["id"]: item["module"] for item in _entries()}


def civil_article_counts() -> dict[str, int]:
    return {item["id"]: item["expected_articles"] for item in _entries()}


def civil_self_scopes() -> dict[str, str | list[str]]:
    return {item["id"]: item["self_scope"] for item in _entries()}
