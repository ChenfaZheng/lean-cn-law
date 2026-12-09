"""Regression fixtures for selecting one official edition from a combined publication."""
from __future__ import annotations

import hashlib
import sys
import unittest
from dataclasses import replace
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))

from court_sources import OfficialSource, extract_official_text


HTML = """<div>第一条 域外广告</div><div class="txt_txt">
<p>第一条公告之外的内容</p><p>旧文结尾。</p>
<section><p>根据有关法律，制定本解释。</p><p>一、一般规定</p>
<p>第一条第一个<span>完整</span>条文。<br />继续款，包括标点；</p>
<p>（一）测试项目。</p><p>第二条 本解释自2026年6月30日起施行。</p>
<p>本解释施行后尚未终审的案件，适用本解释。</p></section>
<p>相关链接：不属于规范正文</p></div><footer>末尾索引</footer>"""
SOURCE = OfficialSource(
    url="https://www.court.gov.cn/zixun/xiangqing/1.html",
    start_marker="根据有关法律，制定本解释。",
    end_marker="本解释施行后尚未终审的案件",
)
BODY = (
    "根据有关法律，制定本解释。\n\n"
    "## 一、一般规定\n\n"
    "第一条 第一个完整条文。\n\n继续款，包括标点；\n\n"
    "（一）测试项目。\n\n第二条 本解释自2026年6月30日起施行。\n\n"
    "本解释施行后尚未终审的案件，适用本解释。\n"
)


class CourtSourcesTest(unittest.TestCase):
    def test_slice_preserves_text_and_transition_paragraph(self):
        self.assertEqual(extract_official_text(SOURCE, HTML), BODY)

    def test_pin_rejects_same_structure_with_changed_wording(self):
        pinned = replace(SOURCE, expected_text_sha256=hashlib.sha256(BODY.encode()).hexdigest())
        self.assertEqual(extract_official_text(pinned, HTML), BODY)
        with self.assertRaisesRegex(ValueError, "text drift"):
            extract_official_text(pinned, HTML.replace("适用本解释。", "不适用本解释。"))

    def test_ambiguous_and_missing_markers_fail_closed(self):
        with self.assertRaisesRegex(ValueError, "matches 2"):
            extract_official_text(replace(SOURCE, start_marker="第一条"), HTML)
        with self.assertRaisesRegex(ValueError, "matches 0"):
            extract_official_text(replace(SOURCE, end_marker="不存在的结束段"), HTML)
        scoped = replace(SOURCE, start_marker="第一条", start_occurrence=2)
        self.assertTrue(extract_official_text(scoped, HTML).startswith("第一条 第一个完整条文"))

    def test_no_fallback_to_layout_text_when_body_is_missing(self):
        with self.assertRaisesRegex(ValueError, "No official content body"):
            extract_official_text(SOURCE, HTML.replace("txt_txt", "unrelated"))


if __name__ == "__main__":
    unittest.main()
