from pathlib import Path
import sys
from types import SimpleNamespace as S
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from dated_references import day_key, render_dated_references
from parsers import ArticleId


class DatedReferencesTest(unittest.TestCase):
    def setUp(self):
        self.c=[{'id':'older','effective_date':'2020-02-29'},
                {'id':'newer','effective_date':'2025-09-01'}]
        self.s={'older':{32:S(paragraphs=[S(para_no=1),S(para_no=2)])},
                'newer':{21:S(paragraphs=[S(para_no=1),S(para_no=2)])}}
        self.r=[dict(law_id='older',article=32,paragraph=1,authority_id='newer',
                     authority_article=21,effective_date='2025-09-01')]
        self.edges=[S(target_law_id='older',target_article=32,target_para=1,
                      source_law_id='newer',source_article=21,source_para=1)]

    def output(self, edges=None):
        return render_dated_references(self.c,self.s,self.r,self.edges if edges is None else edges)

    def test_boundary_sibling_and_authority(self):
        got=self.output()
        self.assertIn('⟨⟨"older", 32, 0, 1⟩, 20200229, some 20250901⟩',got)
        self.assertIn('⟨⟨"older", 32, 0, 2⟩, 20200229, none⟩',got)
        self.assertIn('⟨⟨"newer", 21, 0, 1⟩, ⟨"older", 32, 0, 1⟩, 20250901⟩',got)
        self.assertEqual(day_key('2020-02-29'),20200229)

    def test_ambiguous_or_missing_text_ref_uses_article_root(self):
        target='⟨⟨"newer", 21, 0, 0⟩, ⟨"older", 32, 0, 1⟩, 20250901⟩'
        self.assertIn(target,self.output([]))
        second=S(**(vars(self.edges[0])|{'source_para':2}))
        self.assertIn(target,self.output([self.edges[0],second]))
        self.assertEqual(self.output([self.edges[0],second]),self.output([second,self.edges[0]]))

    def test_bad_date_rejected(self):
        for v in ('2025-02-29','20250901','2025-9-1'):
            with self.subTest(v=v),self.assertRaises(ValueError):day_key(v)
        for bad in ('2020-02-29', '2025-08-31'):
            with self.subTest(effective_date=bad):
                self.r[0]['effective_date']=bad
                with self.assertRaisesRegex(ValueError,'Invalid commencement'):self.output()

    def test_duplicate_repeal_rejected(self):
        self.r.append(dict(self.r[0]))
        with self.assertRaisesRegex(ValueError,'Duplicate repeal'):self.output()

    def test_missing_target_paragraph_rejected(self):
        self.r[0]['paragraph']=99
        with self.assertRaisesRegex(ValueError,'Missing target paragraph'):self.output()

    def test_inserted_article_id_sorts_and_renders_with_integer_articles(self):
        inserted = ArticleId(17, 1)
        self.s['older'][17] = S(paragraphs=[S(para_no=1)])
        self.s['older'][inserted] = S(paragraphs=[S(para_no=1), S(para_no=2)])
        self.r = [
            dict(law_id='older', article=inserted, paragraph=1, authority_id='newer',
                 authority_article=21, effective_date='2025-09-01'),
            dict(law_id='older', article=17, paragraph=1, authority_id='newer',
                 authority_article=21, effective_date='2025-09-01'),
        ]
        got = self.output([])
        self.assertIn('⟨⟨"older", 17, 0, 1⟩, 20200229, some 20250901⟩', got)
        self.assertIn('⟨⟨"older", 17, 1, 1⟩, 20200229, some 20250901⟩', got)
        self.assertIn('⟨⟨"older", 17, 1, 2⟩, 20200229, none⟩', got)
        self.assertLess(
            got.index('⟨"older", 17, 0, 1⟩'),
            got.index('⟨"older", 17, 1, 1⟩'),
        )

    def test_provision_windows_cover_corpora_historical_editions_and_partial_repeals(self):
        hist = [{'id': 'older_2015', 'effective_date': '2015-03-15'}]
        ev = [{
            'event_id': 'older_2020_amendment',
            'kind': 'amendment',
            'effective': '2020-02-29',
            'old_editions': ['older_2015'],
            'new_editions': ['older'],
        }]
        got = render_dated_references(
            self.c, self.s, self.r, self.edges,
            historical_editions=hist, edition_events=ev,
        )
        self.assertIn('⟨.corpus "older", 20200229, none⟩', got)
        self.assertIn('⟨.corpus "newer", 20250901, none⟩', got)
        self.assertIn('⟨.corpus "older_2015", 20150315, some (20200229, .superseded)⟩', got)
        self.assertIn('⟨.provision "older" ⟨32, 0⟩ [1], 20200229, some (20250901, .repealed)⟩', got)
        self.assertNotIn('⟨.provision "older" ⟨32, 0⟩ [2]', got)

    def test_provision_windows_support_deep_paths_and_reject_invalid_events(self):
        self.r[0]['path'] = [1, 5, 4]
        self.r[0]['end_reason'] = 'expired'
        got = self.output()
        self.assertIn('⟨.provision "older" ⟨32, 0⟩ [1, 5, 4], 20200229, some (20250901, .expired)⟩', got)

        bad_ev = [{
            'event_id': 'bad_end',
            'kind': 'amendment',
            'effective': '2015-03-15',
            'old_editions': ['older_2015'],
            'new_editions': ['older'],
        }]
        with self.assertRaisesRegex(ValueError, 'Invalid edition timeline'):
            render_dated_references(
                self.c, self.s, [], [],
                historical_editions=[{'id': 'older_2015', 'effective_date': '2015-03-15'}],
                edition_events=bad_ev,
            )

        self.r[0]['path'] = [1, 0]
        with self.assertRaisesRegex(ValueError, 'Invalid structural path'):
            self.output()

    def test_provision_repeal_after_edition_end_rejected(self):
        ev = [{
            'event_id': 'older_repeal',
            'kind': 'repeal',
            'effective': '2025-01-01',
            'old_editions': ['older'],
            'new_editions': [],
        }]
        with self.assertRaisesRegex(ValueError, 'exceeds edition end'):
            render_dated_references(self.c, self.s, self.r, self.edges, edition_events=ev)
