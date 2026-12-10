#!/usr/bin/env python3
"""Regression checks for Civil Code book boundaries and citation routing."""

from __future__ import annotations

import pathlib
import unittest

from parsers import Article, ArticleId, ArticleNumber, Paragraph, child_paths, extract_refs_for_corpus, parse_single_markdown

ROOT = pathlib.Path(__file__).resolve().parent.parent


def article(law_id: str, number: ArticleNumber, text: str = "正文。") -> Article:
    return Article(law_id, number, f"第{number}条", [Paragraph(1, text)], [], "fixture.md", 1)


class CivilCodeReferenceTests(unittest.TestCase):
    def refs(self, text: str, source: str = "civil_code_contracts"):
        corpus = {
            "civil_code_contracts": {586: article("civil_code_contracts", 586)},
            "civil_code_succession": {1121: article("civil_code_succession", 1121)},
        }
        corpus.setdefault(source, {})[588 if source == "civil_code_contracts" else 1] = article(
            source, 588 if source == "civil_code_contracts" else 1, text
        )
        return extract_refs_for_corpus(corpus)

    def test_whole_code_chain_routes_each_target(self):
        refs = self.refs("本法第五百八十六条、第一千一百二十一条和第四十八条。")
        self.assertEqual(
            [(r.target_law_id, r.target_article, r.is_external, r.resolved) for r in refs],
            [("civil_code_contracts", 586, False, True),
             ("civil_code_succession", 1121, False, True),
             ("civil_code_general", 48, True, True)],
        )

    def test_whole_code_range_keeps_insertions_across_book_boundary(self):
        inserted = ArticleId(988, 1)
        corpora = {
            "civil_code_contracts": {n: article("civil_code_contracts", n)
                                     for n in (988, inserted)},
            "civil_code_personality": {989: article("civil_code_personality", 989)},
            "civil_code_succession": {1121: article("civil_code_succession", 1121,
                                                    "本法第九百八十八条至第九百八十九条。")},
        }
        refs = extract_refs_for_corpus(corpora)
        self.assertEqual([(r.target_law_id, r.target_article) for r in refs],
                         [("civil_code_contracts", 988), ("civil_code_contracts", inserted),
                          ("civil_code_personality", 989)])
        self.assertTrue(all(r.resolved and not r.is_external for r in refs))

    def test_named_code_from_interpretation_reaches_contracts(self):
        refs = self.refs("民法典第五百八十六条第一款。", "civil_code_succession_interp1")
        self.assertEqual(len(refs), 1)
        self.assertEqual((refs[0].target_law_id, refs[0].target_para), ("civil_code_contracts", 1))
        self.assertTrue(refs[0].resolved)
        self.assertFalse(refs[0].is_external)

    def test_this_book_cannot_escape_to_loaded_or_missing_book(self):
        for number in ("第一千一百二十一条", "第四十八条"):
            with self.subTest(number=number):
                ref = self.refs(f"本编{number}。")[0]
                self.assertEqual(ref.target_law_id, "civil_code_contracts")
                self.assertFalse(ref.resolved)
                self.assertFalse(ref.is_external)
                self.assertIn("outside", ref.resolution_note)

    def test_this_book_resolves_in_same_book(self):
        ref = self.refs("本编第五百八十六条。")[0]
        self.assertTrue(ref.resolved)
        self.assertFalse(ref.is_external)

    def test_missing_article_in_loaded_book_is_not_external(self):
        for prefix in ("本法", "本编", "民法典"):
            with self.subTest(prefix=prefix):
                ref = self.refs(f"{prefix}第五百八十七条。")[0]
                self.assertFalse(ref.resolved)
                self.assertFalse(ref.is_external)

    def test_missing_paragraph_in_loaded_book_is_unresolved(self):
        ref = self.refs("本法第五百八十六条第二款。")[0]
        self.assertFalse(ref.resolved)
        self.assertFalse(ref.is_external)

    def test_unknown_code_article_is_not_external_coverage(self):
        ref = self.refs("民法典第一千二百六十一条。")[0]
        self.assertFalse(ref.resolved)
        self.assertFalse(ref.is_external)

    def test_supplementary_provisions_are_external_until_loaded(self):
        refs = self.refs("本法第一千二百五十九条、第一千二百六十条。")
        self.assertEqual(len(refs), 2)
        self.assertTrue(all(r.is_external for r in refs))
        self.assertTrue(all(r.target_law_id == "civil_code_supplementary" for r in refs))

    def test_supplementary_provisions_have_whole_code_but_no_book_self_scope(self):
        law = "civil_code_supplementary"
        refs = self.refs("本法第五百八十六条。本编第一千二百五十九条。", law)
        self.assertTrue(refs[0].resolved and not refs[0].is_external)
        self.assertEqual((refs[0].target_law_id, refs[0].target_article), ("civil_code_contracts", 586))
        self.assertFalse(refs[1].resolved or refs[1].is_external)

    def test_interpretation_does_not_acquire_whole_code_self_scope(self):
        ref = self.refs("本法第五百八十六条。", "civil_code_succession_interp1")[0]
        self.assertFalse(ref.resolved)
        self.assertFalse(ref.is_external)


class FamilyCorpusTests(unittest.TestCase):
    def test_adoption_exceptions_keep_all_article_targets(self):
        law = "civil_code_family"
        rel = f"corpus/{law}.md"
        book = {a.article_no: a for a in parse_single_markdown(law, ROOT / rel, rel)}
        refs = extract_refs_for_corpus({law: book})
        targets = [(r.source_article, r.source_para, r.target_article, r.target_para) for r in refs
                   if r.source_article in (1099, 1103) and r.resolved and not r.is_external]
        self.assertEqual(sorted(targets), [
            (1099, 1, 1093, None), (1099, 1, 1094, None), (1099, 1, 1102, None),
            (1099, 2, 1098, None), (1103, 1, 1093, None), (1103, 1, 1094, None),
            (1103, 1, 1098, None), (1103, 1, 1100, 1),
        ])
        self.assertIn([1, 3], child_paths(book[1093]))
        self.assertIn([1, 3], child_paths(book[1094]))
        self.assertIn([1, 1], child_paths(book[1098]))

    def test_item_chain_preserves_paragraph_and_stops_at_new_sentence(self):
        law = "civil_code_family"
        text = "本法第一千零九十四条第一款第（一）项、第二项和第一千零九十八条。第一千一百条另有规定。"
        corpus = {law: {n: article(law, n) for n in (1094, 1098, 1100)}}
        corpus[law][1103] = article(law, 1103, text)
        refs = extract_refs_for_corpus(corpus)
        self.assertEqual([(r.target_article, r.target_para) for r in refs], [(1094, 1), (1098, None)])


class GeneralCorpusTests(unittest.TestCase):
    def test_succession_interpretation_locates_general_article_48(self):
        corpus = {}
        for law_id in ("civil_code_general", "civil_code_succession_interp1"):
            rel = f"corpus/{law_id}.md"
            corpus[law_id] = {a.article_no: a for a in parse_single_markdown(law_id, ROOT / rel, rel)}
        self.assertEqual(list(corpus["civil_code_general"]), list(range(1, 205)))
        refs = [r for r in extract_refs_for_corpus(corpus)
                if r.source_law_id == "civil_code_succession_interp1" and r.source_article == 1]
        self.assertEqual([(r.target_law_id, r.target_article, r.resolved, r.is_external) for r in refs],
                         [("civil_code_general", 48, True, False)])


class ContractCorpusTests(unittest.TestCase):
    def test_complete_contract_book_range(self):
        articles = parse_single_markdown(
            "civil_code_contracts", ROOT / "corpus/civil_code_contracts.md", "corpus/civil_code_contracts.md"
        )
        self.assertEqual([a.article_no for a in articles], list(range(463, 989)))
        # Keep the two cap clauses and the two remedy clauses as separate 款.
        by_number = {a.article_no: a for a in articles}
        self.assertEqual(len(by_number[586].paragraphs), 2)
        self.assertEqual(len(by_number[588].paragraphs), 2)


class PropertyCorpusTests(unittest.TestCase):
    def property_articles(self):
        return parse_single_markdown(
            "civil_code_property", ROOT / "corpus/civil_code_property.md", "corpus/civil_code_property.md"
        )

    def test_complete_property_book_and_voting_structure(self):
        articles = self.property_articles()
        self.assertEqual([a.article_no for a in articles], list(range(205, 463)))
        voting = next(a for a in articles if a.article_no == 278)
        self.assertEqual(len(voting.paragraphs), 2)
        self.assertEqual(len(voting.paragraphs[0].items), 9)
        self.assertIn("使用", voting.paragraphs[0].items[4])
        self.assertIn("筹集", voting.paragraphs[0].items[5])
        self.assertIn("过半数", voting.paragraphs[1].text)

    def test_property_whole_code_chain_resolves_within_book(self):
        corpus = {"civil_code_property": {a.article_no: a for a in self.property_articles()}}
        refs = extract_refs_for_corpus(corpus)
        # Article 327 cites both expropriation and requisition compensation.
        chain = [r for r in refs if r.source_law_id == "civil_code_property"
                 and r.source_article == 327 and r.target_article in (243, 245)]
        self.assertEqual({r.target_article for r in chain}, {243, 245})
        self.assertTrue(all(r.resolved and not r.is_external for r in chain))

    def test_loaded_property_target_is_internal(self):
        corpus = {
            "civil_code_property": {278: article("civil_code_property", 278)},
            "civil_code_contracts": {586: article("civil_code_contracts", 586, "本法第二百七十八条。")},
        }
        ref = extract_refs_for_corpus(corpus)[0]
        self.assertEqual(ref.target_law_id, "civil_code_property")
        self.assertTrue(ref.resolved)
        self.assertFalse(ref.is_external)

    def test_condominium_interpretation_points_to_loaded_voting_paragraph(self):
        law_id = "condominium_ownership_interp"
        rel = f"corpus/{law_id}.md"
        interpretation = parse_single_markdown(law_id, ROOT / rel, rel)
        corpus = {
            law_id: {a.article_no: a for a in interpretation},
            "civil_code_property": {a.article_no: a for a in self.property_articles()},
        }
        refs = extract_refs_for_corpus(corpus)
        targets = [(r.source_article, r.target_para) for r in refs
                   if r.source_law_id == law_id and r.source_article in (7, 8, 9)
                   and r.target_law_id == "civil_code_property" and r.target_article == 278
                   and r.resolved and not r.is_external]
        self.assertEqual(sorted(targets), [(7, 1), (8, 2), (9, 2)])

    def test_property_rejects_wrong_self_reference_keyword(self):
        corpus = {"civil_code_property": {
            278: article("civil_code_property", 278),
            280: article("civil_code_property", 280, "本条例第二百七十八条。"),
        }}
        ref = extract_refs_for_corpus(corpus)[0]
        self.assertFalse(ref.resolved)
        self.assertFalse(ref.is_external)


if __name__ == "__main__":
    unittest.main()
