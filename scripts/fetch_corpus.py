#!/usr/bin/env python3
"""Fetch verbatim authoritative PRC statutory texts into corpus/ and write corpus/manifest.json.

Sources:
- LawRefBook/Laws (verbatim mirror of 国家法律法规数据库 flk.npc.gov.cn)
- Cross-mapped to lexifina/china-law paths for future global-law integration.
"""

from __future__ import annotations

import hashlib
import json
import pathlib
import subprocess
import urllib.parse
import urllib.request
from dataclasses import dataclass
from typing import List


ROOT = pathlib.Path(__file__).resolve().parent.parent
CORPUS_DIR = ROOT / "corpus"

RAW_BASE = "https://raw.githubusercontent.com/LawRefBook/Laws/master/"


@dataclass(frozen=True)
class CorpusSpec:
    id: str
    local_file: str
    lawrefbook_path: str
    china_law_path: str
    title_zh: str
    title_en: str
    norm_level: str
    enacted_date: str
    amended_date: str
    effective_date: str
    expected_start_article: int
    parent_law_id: str | None = None


SPECS: List[CorpusSpec] = [
    CorpusSpec(
        id="labor_contract_law",
        local_file="labor_contract_law.md",
        lawrefbook_path="社会法/劳动合同法(2012-12-28).md",
        china_law_path="法律/劳动合同法",
        title_zh="中华人民共和国劳动合同法",
        title_en="Labor Contract Law of the People's Republic of China",
        norm_level="nationalLaw",
        enacted_date="2007-06-29",
        amended_date="2012-12-28",
        effective_date="2013-07-01",
        expected_start_article=1,
        parent_law_id=None,
    ),
    CorpusSpec(
        id="labor_contract_law_impl",
        local_file="labor_contract_law_impl.md",
        lawrefbook_path="行政法规/劳动合同法实施条例(2008-09-18).md",
        china_law_path="行政法规/中华人民共和国劳动合同法实施条例",
        title_zh="中华人民共和国劳动合同法实施条例",
        title_en="Implementing Regulations for the Labor Contract Law of the PRC",
        norm_level="adminRegulation",
        enacted_date="2008-09-18",
        amended_date="2008-09-18",
        effective_date="2008-09-18",
        expected_start_article=1,
        parent_law_id="labor_contract_law",
    ),
    CorpusSpec(
        id="income_tax_law",
        local_file="income_tax_law.md",
        lawrefbook_path="经济法/个人所得税法(2018-08-31).md",
        china_law_path="法律/个人所得税法",
        title_zh="中华人民共和国个人所得税法",
        title_en="Individual Income Tax Law of the People's Republic of China",
        norm_level="nationalLaw",
        enacted_date="1980-09-10",
        amended_date="2018-08-31",
        effective_date="2019-01-01",
        expected_start_article=1,
        parent_law_id=None,
    ),
    CorpusSpec(
        id="income_tax_impl",
        local_file="income_tax_impl.md",
        lawrefbook_path="行政法规/个人所得税法实施条例(2018-12-18).md",
        china_law_path="行政法规/中华人民共和国个人所得税法实施条例",
        title_zh="中华人民共和国个人所得税法实施条例",
        title_en="Implementing Regulations for the Individual Income Tax Law of the PRC",
        norm_level="adminRegulation",
        enacted_date="1994-01-28",
        amended_date="2018-12-18",
        effective_date="2019-01-01",
        expected_start_article=1,
        parent_law_id="income_tax_law",
    ),
    CorpusSpec(
        id="civil_code_property",
        local_file="civil_code_property.md",
        lawrefbook_path="民法典/物权编.md",
        china_law_path="法律/民法典",
        title_zh="中华人民共和国民法典（第二编 物权）",
        title_en="Civil Code of the PRC (Book II: Real Rights)",
        norm_level="nationalLaw",
        enacted_date="2020-05-28",
        amended_date="2020-05-28",
        effective_date="2021-01-01",
        expected_start_article=205,
        parent_law_id=None,
    ),
    CorpusSpec(
        id="civil_code_contracts",
        local_file="civil_code_contracts.md",
        lawrefbook_path="民法典/合同编.md",
        china_law_path="法律/民法典",
        title_zh="中华人民共和国民法典（第三编 合同）",
        title_en="Civil Code of the PRC (Book III: Contracts)",
        norm_level="nationalLaw",
        enacted_date="2020-05-28",
        amended_date="2020-05-28",
        effective_date="2021-01-01",
        expected_start_article=463,
        parent_law_id=None,
    ),
    CorpusSpec(
        id="civil_code_succession",
        local_file="civil_code_succession.md",
        lawrefbook_path="民法典/继承编.md",
        china_law_path="法律/民法典",
        title_zh="中华人民共和国民法典（第六编 继承）",
        title_en="Civil Code of the PRC (Book VI: Succession)",
        norm_level="nationalLaw",
        enacted_date="2020-05-28",
        amended_date="2020-05-28",
        effective_date="2021-01-01",
        expected_start_article=1119,
        parent_law_id=None,
    ),
    CorpusSpec(
        id="civil_code_succession_interp1",
        local_file="civil_code_succession_interp1.md",
        lawrefbook_path="司法解释/最高人民法院关于适用《民法典》继承编的解释（一）(2020-12-29).md",
        china_law_path="司法解释/最高人民法院关于适用《中华人民共和国民法典》继承编的解释（一）",
        title_zh="最高人民法院关于适用《中华人民共和国民法典》继承编的解释（一）",
        title_en="Supreme People's Court Interpretation (I) on Book VI (Succession) of the Civil Code",
        norm_level="judicialInterpretation",
        enacted_date="2020-12-29",
        amended_date="2020-12-29",
        effective_date="2021-01-01",
        expected_start_article=1,
        parent_law_id="civil_code_succession",
    ),
    CorpusSpec(
        id="enterprise_bankruptcy_law",
        local_file="enterprise_bankruptcy_law.md",
        lawrefbook_path="民法商法/企业破产法(2006-08-27).md",
        china_law_path="法律/企业破产法",
        title_zh="中华人民共和国企业破产法",
        title_en="Enterprise Bankruptcy Law of the People's Republic of China",
        norm_level="nationalLaw",
        enacted_date="2006-08-27",
        amended_date="2006-08-27",
        effective_date="2007-06-01",
        expected_start_article=1,
        parent_law_id=None,
    ),
]


def fetch_raw_text(lawrefbook_path: str) -> tuple[str, str]:
    encoded = urllib.parse.quote(lawrefbook_path, safe="/")
    raw_url = RAW_BASE + encoded
    try:
        req = urllib.request.Request(raw_url, headers={"User-Agent": "lean-cn-law/0.1"})
        with urllib.request.urlopen(req, timeout=30) as resp:
            data = resp.read().decode("utf-8")
        return data, raw_url
    except Exception:
        api_path = f"repos/LawRefBook/Laws/contents/{encoded}"
        blob_url = f"https://github.com/LawRefBook/Laws/blob/master/{encoded}"
        try:
            # raw.githubusercontent.com is unreachable on some networks; the REST API serves the same
            # bytes, so the canonical raw URL is still recorded as the source.
            req = urllib.request.Request(
                f"https://api.github.com/{api_path}",
                headers={"User-Agent": "lean-cn-law/0.1", "Accept": "application/vnd.github.raw"},
            )
            with urllib.request.urlopen(req, timeout=30) as resp:
                return resp.read().decode("utf-8"), raw_url
        except Exception:
            out = subprocess.check_output(
                ["gh", "api", "-H", "Accept: application/vnd.github.raw", api_path],
                timeout=30,
            )
            return out.decode("utf-8"), blob_url


def main() -> None:
    CORPUS_DIR.mkdir(parents=True, exist_ok=True)
    entries = []
    for spec in SPECS:
        text, source_url = fetch_raw_text(spec.lawrefbook_path)
        normalized = text.replace("\r\n", "\n").replace("\r", "\n")
        if not normalized.endswith("\n"):
            normalized += "\n"
        out_path = CORPUS_DIR / spec.local_file
        out_path.write_bytes(normalized.encode("utf-8"))
        sha256 = hashlib.sha256(normalized.encode("utf-8")).hexdigest()
        entries.append(
            {
                "id": spec.id,
                "local_file": f"corpus/{spec.local_file}",
                "lawrefbook_path": spec.lawrefbook_path,
                "china_law_path": spec.china_law_path,
                "source_url": source_url,
                "title_zh": spec.title_zh,
                "title_en": spec.title_en,
                "norm_level": spec.norm_level,
                "enacted_date": spec.enacted_date,
                "amended_date": spec.amended_date,
                "effective_date": spec.effective_date,
                "expected_start_article": spec.expected_start_article,
                "parent_law_id": spec.parent_law_id,
                "sha256": sha256,
                "bytes": len(normalized.encode("utf-8")),
                "lines": normalized.count("\n"),
            }
        )
        print(f"Fetched {spec.local_file}: {len(normalized.splitlines())} lines, sha256={sha256[:12]}...")

    manifest = {
        "schema_version": "0.1.0",
        "source_authority": "国家法律法规数据库 (flk.npc.gov.cn) via LawRefBook/Laws",
        "lexifina_alignment": "lexifina/china-law",
        "corpora": entries,
    }
    manifest_path = CORPUS_DIR / "manifest.json"
    manifest_bytes = (json.dumps(manifest, ensure_ascii=False, indent=2) + "\n").encode("utf-8")
    manifest_path.write_bytes(manifest_bytes)
    print(f"Wrote {manifest_path}")


if __name__ == "__main__":
    main()
