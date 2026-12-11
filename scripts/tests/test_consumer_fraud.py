"""Offline regressions for the consumer-law editions and phase-3 isolation."""
import hashlib
import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / 'scripts'))
import build_site
from court_sources import OfficialSource, extract_official_text
from fetch_corpus import SPECS
from parsers import parse_single_markdown, extract_refs_for_corpus, child_paths, ITEM_RE, parse_china_law_dir

IDS = ('consumer_protection_law', 'consumer_protection_impl')

class ConsumerCorpusTests(unittest.TestCase):
    def test_official_bodies_match_independent_pins(self):
        specs = {s.id: s for s in SPECS}
        for ident in IDS:
            raw = (ROOT / 'corpus' / (ident + '.md')).read_text(encoding='utf-8')
            body = raw.split('<!-- INFO END -->\n\n', 1)[1]
            self.assertEqual(hashlib.sha256(body.encode()).hexdigest(),
                             specs[ident].official_source.expected_text_sha256)

    def test_complete_article_inventory_and_operative_wording(self):
        expected = dict(zip(IDS, (63, 53)))
        for ident, count in expected.items():
            articles = parse_single_markdown(ident, ROOT / 'corpus' / (ident + '.md'), '')
            self.assertEqual([a.article_no for a in articles], list(range(1, count + 1)))
        law = (ROOT / 'corpus/consumer_protection_law.md').read_text()
        impl = (ROOT / 'corpus/consumer_protection_impl.md').read_text()
        self.assertIn('法律另有规定的，依照其规定。', law)
        self.assertIn('不影响商品或者服务质量且不会对消费者造成误导', impl)
        self.assertIn('不适用消费者权益保护法第五十五条第一款的规定', impl)

    def test_cross_law_references_resolve_to_article_55_paragraph_1(self):
        statutes = {}
        for ident in IDS:
            articles = parse_single_markdown(ident, ROOT / 'corpus' / (ident + '.md'), '')
            statutes[ident] = {a.article_no: a for a in articles}
        refs = extract_refs_for_corpus(statutes)
        targets = [r for r in refs if r.source_law_id == IDS[1] and r.source_article == 49]
        self.assertGreaterEqual(len(targets), 2)
        for ref in targets:
            self.assertEqual(ref.target_law_id, IDS[0])
            self.assertEqual(ref.target_article, 55)
            self.assertEqual(ref.target_para, 1)
            self.assertTrue(ref.resolved)

    def test_ascii_items_preserve_real_paragraphs_and_paths(self):
        ident = IDS[0]
        articles = parse_single_markdown(ident, ROOT / 'corpus' / (ident + '.md'), '')
        by_id = {a.article_no: a for a in articles}
        self.assertEqual(sum(len(a.paragraphs) for a in articles), 103)
        self.assertEqual(sum(len(p.items) for a in articles for p in a.paragraphs), 36)
        for number, paragraphs, items in [(25, 3, 4), (37, 4, 8), (39, 1, 5),
                                          (48, 2, 9), (56, 2, 10)]:
            article = by_id[number]
            self.assertEqual(len(article.paragraphs), paragraphs)
            self.assertEqual(child_paths(article), [[1, i] for i in range(1, items + 1)])
        refs = extract_refs_for_corpus({ident: by_id})
        preceding = [r for r in refs if r.source_article in (25, 56) and r.words == '前款']
        self.assertEqual({(r.source_article, r.source_para, r.target_para) for r in preceding},
                         {(25, 2, 1), (56, 2, 1)})

    def test_existing_contract_interpretation_ascii_items(self):
        ident = 'civil_code_contract_general_interp'
        articles = parse_single_markdown(ident, ROOT / 'corpus' / (ident + '.md'), '')
        article = next(a for a in articles if a.article_no == 16)
        self.assertEqual(len(article.paragraphs), 3)
        self.assertEqual(child_paths(article), [[1, n] for n in range(1, 6)])
        self.assertEqual(sum(len(a.paragraphs) for a in articles), 152)
        self.assertEqual(sum(len(p.items) for a in articles for p in a.paragraphs), 28)

    def test_directory_parser_uses_same_paired_item_rule(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / '第一条.md').write_text('第一条 列举：\n\n(一)甲；\n\n（二）乙。\n\n后款。\n')
            article = parse_china_law_dir('fixture', root)[0]
            self.assertEqual(len(article.paragraphs), 2)
            self.assertEqual(child_paths(article), [[1, 1], [1, 2]])

    def test_item_delimiters_must_be_paired(self):
        for label in ['（一）', '(一)']:
            self.assertEqual(ITEM_RE.match(label).group('ordinal'), '一')
        for label in ['（一)', '(一）', '(1)', '1.5', '(普通括注)']:
            self.assertIsNone(ITEM_RE.match(label))

    def test_extraction_rejects_changed_official_wording(self):
        source = OfficialSource('https://www.mee.gov.cn/example', '第一条', '第二条',
                                body_selector='id:body')
        raw = '<div id="body"><p>第一条 原文。</p><p>第二条 终。</p></div>'
        digest = hashlib.sha256(extract_official_text(source, raw).encode()).hexdigest()
        pinned = OfficialSource(source.url, source.start_marker, source.end_marker,
                                body_selector=source.body_selector, expected_text_sha256=digest)
        self.assertEqual(extract_official_text(pinned, raw), '第一条 原文。\n\n第二条 终。\n')
        with self.assertRaises(ValueError):
            extract_official_text(pinned, raw.replace('原文', '改文'))

class PhaseThreeArchiveTests(unittest.TestCase):
    def test_phase_three_is_not_embedded_in_phase_two(self):
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / 'mapping.md'
            source.write_text('一期\n<!-- phase:v0.2 -->\n二期\n<!-- phase:v0.3 -->\n三期\n')
            self.assertEqual(build_site.read_phase2_markdown(source), '二期')

    def test_inline_marker_documentation_does_not_cut_archive(self):
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / 'guide.md'
            source.write_text('一期\n<!-- phase:v0.2 -->\n说明 `<!-- phase:v0.3 -->`\n仍属二期\n')
            self.assertIn('仍属二期', build_site.read_phase2_markdown(source))

    def test_reports_ignore_live_metrics_and_match_archive(self):
        with patch.object(build_site, 'compute_repo_metrics', side_effect=AssertionError('live metrics')):
            for lang, render in [('zh', build_site.render_phase2_research_zh),
                                 ('en', build_site.render_phase2_research_en)]:
                path = ROOT / ('site/' + ('en/' if lang == 'en' else '') + 'research/phase-2.html')
                self.assertEqual(render(), path.read_text(encoding='utf-8'))

    def test_snapshot_has_provenance_and_consistent_totals(self):
        snapshot = json.loads((ROOT / 'scripts/phase2_report_metrics.json').read_text())
        self.assertRegex(snapshot['commit'], r'^[0-9a-f]{40}$')
        self.assertEqual(snapshot['metrics']['total_corpora'], 52)
        self.assertEqual(snapshot['metrics']['total_articles'], 3054)
        self.assertEqual(snapshot['metrics']['total_theorems'], 853)

if __name__ == '__main__':
    unittest.main()
