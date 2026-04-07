# DLH Overleaf templates

LaTeX templates for *The Journal for Digital Legal History*, mirroring
the published house style. The package contains two templates that
share a single class file: one for research articles and one for data
articles.

## Files

- `dlh.cls`         — document class (fonts, layout, headings, metadata,
                       footers, CRediT helper, ORCID helper)
- `dlh-logo.jpg`    — journal logo, used on the cover and inside-page header
- `article.tex`     — research article template (free structure between
                       introduction and conclusion)
- `dataarticle.tex` — data article template (strict prescribed outline)
- `references.bib`  — sample BibTeX bibliography
- `README.md`       — this file

## Compiling

The templates compile under any LaTeX engine — **pdfLaTeX**, **XeLaTeX**,
or **LuaLaTeX** — thanks to the `carlito` CTAN package, which ships
both Type-1 and OpenType versions of the font. No compiler change is
required; Overleaf's default pdfLaTeX setting will work.

In Overleaf:

1. Compress the folder as a `.zip` archive.
2. **New Project → Upload Project**, and select the archive.
3. Set the **Main document** to `article.tex` or `dataarticle.tex`,
   depending on which template is being used.

## Adding ORCID identifiers

The `\dlhorcid{...}` helper renders a small linked iD next to an
author's name, used inside the `{Author}` argument of `\dlhmeta`:

```
{Jane Q.\ Historian \dlhorcid{0000-0001-2345-6789}}
```

For multiple authors, append `\dlhorcid{...}` to each name in turn.

## CRediT contributor roles

The `\creditroles` macro renders the full fourteen-role CRediT taxonomy
as a table with a blank "Contributor(s)" column for authors to fill in.
It is included in both templates by default. For single-authored
research articles, delete the entire "Author contributions" section
from `article.tex`. For data articles the section is mandatory.

## Layout encoded in `dlh.cls`

- A4 paper, 2.5 cm margins on all sides
- Carlito (Calibri-metric), 11 pt body, single-spaced, justified
- Numbered headings: `1.` for sections, `1.1.` for subsections,
  `1.1.1.` for sub-subsections
- One full line of whitespace above each section heading
- First paragraph after a heading flush left; subsequent paragraphs
  indented by 1.25 em
- Footnotes in 9 pt; no in-text citations, no endnotes
- Footers: ISSN 2796-0226 bottom-left, page number bottom-centre,
  both in 8 pt
- Single quotation marks (`csquotes`); double only for nested quotes
- British English (`babel`)
- Block quotations (over 25 words): indented, no surrounding quotation
  marks (use the `quoting` environment)
- Captions: 9 pt italics, justified, no bold label, no full stop after
  the label. Tables carry the caption above; figures carry it below
- Bibliography unnumbered, 10 pt with hanging indent, rendered by
  `biblatex-chicago` in `notes,short` mode: full bibliographic note on
  first occurrence, short form thereafter, with `Ibid.` for consecutive
  references. Citations are placed by `\autocite{key}`, which produces
  a footnote automatically; discursive notes use `\footnote{...}`, and
  the two streams share a single numbering sequence
- Cover page with full-width logo, CC-BY notice, and bordered metadata
  table; title block on page 2; subsequent pages carry a small logo
  top-right
