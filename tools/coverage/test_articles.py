"""Offline regression tests for CELLAR article extraction. Run with python3 -I tools/coverage/test_articles.py."""

import io
import os
import sys
import unittest
from unittest.mock import patch
import urllib.error
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import articles


def article(number, content, title_class="title-article-norm"):
    return (f'<div class="eli-subdivision" id="art_{number}">'
            f'<p class="{title_class}">Article {number}</p>{content}</div>')


def document(enacting, annex=""):
    return (f'<html xmlns="http://www.w3.org/1999/xhtml"><body>'
            f'<div class="eli-subdivision" id="enc_1">{enacting}</div>{annex}</body></html>').encode()


class ArticleExtractionTests(unittest.TestCase):
    def test_deleted_article_at_end_of_subsection(self):
        text = document('<div id="sbs_2">' + article("57b", "<p>(deleted)</p>") + '</div>'
                        '<div id="sbs_3"><p>Subsection 3</p><p>Scope</p>' +
                        article("57c", "<p>A scheme applies.</p>") + '</div>')
        self.assertEqual(articles.document_articles(text), (["57c"], ["57b"]))

    def test_quote_does_not_create_an_article_of_the_amending_act(self):
        quoted = ('<p>The following provisions are inserted in the earlier act:</p>'
                  '<p class="title-article-quoted">Article 50a</p><p>First inserted rule.</p>'
                  '<p class="title-article-quoted">Article 50b</p><p>Second inserted rule.</p>')
        text = document(article("50a", "<p>A genuine rule of this act.</p>") +
                        article("520", quoted) + article("520aa", "<p>Final rule.</p>"))
        self.assertEqual(articles.document_articles(text), (["50a", "520", "520aa"], []))

    def test_original_oj_amendment_with_quoted_article_blocks(self):
        # 32020L1057 Art. 2(11). The final quote can follow a footnote, outside the last div.
        block = ('<table><tr><td><p>Articles 12 to 15 are replaced by the following:</p>'
                 '<div id="012"><p class="oj-ti-art">‘Article 12</p><p>First.</p></div>'
                 '<div id="013"><p class="oj-ti-art">Article 13</p><p>Second.</p></div>'
                 '<div id="014"><p class="oj-ti-art">Article 14</p><p>Third.</p></div>'
                 '<div id="015"><p class="oj-ti-art">Article 15</p><p>Fourth.</p></div>'
                 '<p class="oj-note">(*6) Source.’;"</p></td></tr></table>')
        text = document(article("2", block, "oj-ti-art") + article("3", "<p>Other.</p>"))
        self.assertEqual(articles.parse_articles(articles.text_lines(text))[0],
                         ["2", "13", "14", "15", "3"])
        self.assertEqual(articles.document_articles(text), (["2", "3"], []))

    def test_footnote_references_after_a_heading(self):
        # 01972R0574-20090302: "Article 95 ( 3 )" has spaces inside the brackets.
        lines = ["Article 94 (9)", "Refund.", "Article 95 ( 3 )", "Refund to pensioners.",
                 "Article 96 (A)(11)", "Other."]
        self.assertEqual(articles.parse_articles(lines), (["94", "95", "96"], []))

    def test_heading_without_a_space(self):
        # 01972R0574-20090302 prints "Article32".
        lines = ["Article 31", "Stay.", "Article32", "Miners.", "Article 33", "Other."]
        self.assertEqual(articles.parse_articles(lines), (["31", "32", "33"], []))

    def test_deletion_mark_followed_by_titles(self):
        # 01972R0574-20090302: Arts. 87, 89 and 98 print "…" then the next titles.
        lines = ["Article 86 (8)", "Family allowances.", "Article 87 (8)", "…",
                 "Implementation of Article 74 of the Regulation", "Article 88 (8)",
                 "The provisions apply by analogy.", "Article 89 (8)", "…", "CHAPTER 8",
                 "BENEFITS FOR DEPENDENT CHILDREN OF PENSIONERS", "Article 90", "Claims.",
                 "Article 91", "…", "2. A paragraph still applies."]
        self.assertEqual(articles.parse_articles(lines), (["86", "88", "90", "91"], ["87", "89"]))

    def test_numeric_oj_quote_does_not_hide_own_article(self):
        quote = ('<table><tr><td><div id="002"><p class="oj-ti-art">‘Article 2</p><p>A.</p></div>'
                 '<div id="003A"><p class="oj-ti-art">Article 3a</p><p>B.’;</p></div></td></tr></table>')
        text = document(article("1", quote) + article("2", "<p>Own provision.</p>") +
                        article("3a", "<p>(deleted)</p>"))
        self.assertEqual(articles.document_articles(text), (["1", "2"], ["3a"]))

    def test_unverified_oj_blocks_preserve_flat_headings(self):
        quote = ('<table><tr><td><div id="012"><p class="oj-ti-art">‘Article 12</p><p>A.</p></div>'
                 '<div id="013"><p class="oj-ti-art">Article 13</p><p>B.’;</p></div></td></tr></table>')
        for broken in (quote.replace("‘", ""), quote.replace("’", ""),
                       quote.replace('id="013"', 'id="014"'),
                       quote.replace("td>", "section>"),
                       quote.replace("A.</p>", "A.’;</p>")):
            with self.subTest(broken=broken):
                text = document(article("2", broken) + article("3", "<p>Final.</p>"))
                self.assertEqual(articles.document_articles(text),
                                 articles.parse_articles(articles.text_lines(text)))

    def test_one_deleted_paragraph_does_not_remove_the_article(self):
        text = document(article("3", "<p>▼M1</p><p>————</p><p>1a. A rule still applies.</p>"))
        self.assertEqual(articles.document_articles(text), (["3"], []))

    def test_original_oj_headings_and_separate_annex(self):
        enacting = article("1", "<p>A rule.</p>", "oj-ti-art")
        annex = '<div id="anx_1"><p>ANNEX I</p>' + article("2", "<p>Annex text.</p>") + '</div>'
        self.assertEqual(articles.document_articles(document(enacting, annex)), (["1"], []))

    def test_incomplete_marking_preserves_the_line_based_result(self):
        first = article("1", "<p>(deleted)</p>")
        for last in ('<p class="title-article-norm">Article 2</p><p>Second rule.</p>',
                     '<p>Article 2</p><p>Second rule.</p>',
                     article("2", "<p>Second rule.</p>").replace('id="art_2"', 'id="art_3"')):
            with self.subTest(last=last):
                text = document(first + '<p>Subsection 2</p>' + last)
                self.assertEqual(articles.document_articles(text), (["1", "2"], []))

    def test_body_outside_ordinary_paragraphs_preserves_line_based_result(self):
        for first in (article("1", "Direct text after the title."),
                      article("1", "<p>(deleted)</p>Text after the deleted paragraph."),
                      article("1", "") + "<p>Text outside the wrapper.</p>"):
            with self.subTest(first=first):
                text = document(first + article("2", "<p>Final rule.</p>"))
                self.assertEqual(articles.document_articles(text), (["1", "2"], []))

    def test_non_xml_html_with_subdivision_markup_preserves_the_line_based_result(self):
        text = document(article("13", "<p>An old HTML entity: &nbsp;</p>"))
        self.assertEqual(articles.document_articles(text), (["13"], []))

    def test_legacy_quoted_heading_in_amendment_list(self):
        # 02018R1861-20210803 Art. 63 quotes Articles 27a and 27b of the earlier act.
        text = (b'<html><body><p class="title-article-norm">Article 63</p>'
                b'<div><p>The following provisions are inserted:</p>'
                b'<p class="title-article-quoted">&#8216;Article 27a</p><p>First.</p>'
                b'<p class="title-article-quoted">Article <span>27b</span></p><p>Second.</p></div>'
                b'<p class="title-article-norm">Article 64</p><p>Final.</p></body></html>')
        self.assertEqual(articles.document_articles(text), (["63", "64"], []))

    def test_legacy_quote_does_not_mask_real_deleted_article(self):
        text = (b'<html><body><p class="title-article-norm">Article 1</p>'
                b'<div><p class="title-article-quoted">Article 3</p><p>Quoted rule.</p></div>'
                b'<p class="title-article-norm">Article 2</p><p>Own rule.</p>'
                b'<p class="title-article-norm">Article 3</p><p>(deleted)</p></body></html>')
        self.assertEqual(articles.document_articles(text), (["1", "2"], ["3"]))

    def test_legacy_unclassified_heading_preserves_flat_scan(self):
        text = (b'<html><body><p class="title-article-norm">Article 1</p><p>Rule.</p>'
                b'<p class="title-article-quoted">Article 5</p><p>Quoted.</p>'
                b'<p>Article 2</p><p>Not marked.</p></body></html>')
        self.assertEqual(articles.document_articles(text), (["1", "5", "2"], []))

    def test_older_html_still_uses_the_line_parser(self):
        text = b'<html><body><p>Article 1<p>Original rule.<p>Article 2<p>(repealed)'
        self.assertEqual(articles.document_articles(text), (["1"], ["2"]))


def formex(terms, lang="EN", extra=None):
    doc = ('<CONS.ACT><INFO.CONSLEG CONSLEG.REF="2005R0396" START.DATE="20260819"/>'
           f'<CONS.DOC><BIB.INSTANCE><LG.DOC>{lang}</LG.DOC></BIB.INSTANCE>'
           f'<ENACTING.TERMS>{terms}</ENACTING.TERMS></CONS.DOC>'
           '<CONS.ANNEX><ARTICLE IDENTIFIER="099"/></CONS.ANNEX></CONS.ACT>')
    buf = io.BytesIO()
    with zipfile.ZipFile(buf, "w") as archive:
        archive.writestr("act.doc.xml", "<DOC/>")
        archive.writestr("act.xml", doc)
        if extra is not None:
            archive.writestr("second.xml", extra)
    return buf.getvalue()


class FormexTests(unittest.TestCase):
    version = "02005R0396-20260819"
    opening = '<?CLG.MDFO ID="O1" IDREF="C1" ACTION="DELETED"?>'
    closing = '<?CLG.MDFC ID="C1" IDREF="O1"?>'

    def test_whole_articles_and_deleted_division_but_not_partial_deletions_or_annex(self):
        terms = ('<DIVISION>' + self.opening +
                 '<ARTICLE IDENTIFIER="026"/><ARTICLE IDENTIFIER="027"/>' + self.closing +
                 '<ARTICLE IDENTIFIER="028">' + self.opening + '<PARAG/><PARAG/>' +
                 self.closing + '<PARAG>Remaining rule</PARAG></ARTICLE></DIVISION>' + self.opening +
                 '<DIVISION><ARTICLE IDENTIFIER="036"/><ARTICLE IDENTIFIER="037"/></DIVISION>' +
                 self.closing + '<ARTICLE IDENTIFIER="048A"><ALINEA>Text.</ALINEA></ARTICLE>')
        self.assertEqual(articles.formex_articles(formex(terms), self.version),
                         (["28", "48a"], ["26", "27", "36", "37"]))

    def test_printed_deletion_marker_with_and_without_surviving_text(self):
        terms = ('<ARTICLE IDENTIFIER="057B"><TI.ART>Article 57b</TI.ART>'
                 '<ALINEA>(deleted)</ALINEA></ARTICLE>'
                 '<ARTICLE IDENTIFIER="058"><ALINEA>(deleted)</ALINEA>'
                 '<ALINEA>Surviving rule.</ALINEA></ARTICLE>')
        self.assertEqual(articles.formex_articles(formex(terms), self.version), (["58"], ["57b"]))

    def test_reject_ambiguous_or_incomplete_formex(self):
        item = '<ARTICLE IDENTIFIER="001"><ALINEA>Text.</ALINEA></ARTICLE>'
        for body in (formex(item, lang="FR"), formex(item, extra="<other/>"),
                     formex(item + self.opening), formex(item * 2),
                     formex("<QUOTE>" + item + "</QUOTE>")):
            with self.subTest(length=len(body)), self.assertRaises(ValueError):
                articles.formex_articles(body, self.version)
        with self.assertRaises(ValueError):
            articles.formex_articles(formex(item), "02005R0396-20260512")

    def test_missing_html_retries_the_same_consolidation(self):
        missing = urllib.error.HTTPError("url", 404, "missing", {}, None)
        archive = formex('<ARTICLE IDENTIFIER="001"><ALINEA>Text.</ALINEA></ARTICLE>')
        with patch.object(articles, "http_get", side_effect=[missing, archive]) as get:
            self.assertEqual(articles.fetch_document(self.version), (["1"], []))
            self.assertEqual(get.call_count, 2)
            self.assertEqual(get.call_args[0][0], articles.RESOURCE + self.version)
            self.assertEqual(get.call_args[0][1]["Accept"], "application/zip;mtype=fmx4")

    def test_original_or_transient_error_does_not_trigger_formex(self):
        for version, code in (("32005R0396", 404), (self.version, 503)):
            missing = urllib.error.HTTPError("url", code, "unavailable", {}, None)
            with patch.object(articles, "http_get", side_effect=missing) as get:
                with self.assertRaises(urllib.error.HTTPError):
                    articles.fetch_document(version)
                get.assert_called_once()


if __name__ == "__main__":
    unittest.main()
