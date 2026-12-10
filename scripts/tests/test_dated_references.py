from types import SimpleNamespace as S
import unittest
from dated_references import day_key, render_dated_references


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
        self.r[0]['effective_date']='2020-02-29'
        with self.assertRaisesRegex(ValueError,'Invalid commencement'):self.output()

    def test_duplicate_repeal_rejected(self):
        self.r.append(dict(self.r[0]))
        with self.assertRaisesRegex(ValueError,'Duplicate repeal'):self.output()
