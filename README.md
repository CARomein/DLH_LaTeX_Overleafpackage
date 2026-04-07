# DLH Overleaf Template Package

**Journal for Digital Legal History (DLH)**

This repository provides official LaTeX templates for submissions to the *Journal for Digital Legal History*. It is designed for use on Overleaf or any standard LaTeX environment and reproduces the journal’s house style.

---

## 📦 Package Contents

* `dlh.cls`
  Custom document class defining layout, typography, metadata structure, and journal styling.

* `article.tex`
  Template for **research articles** (flexible structure between introduction and conclusion).

* `dataarticle.tex`
  Template for **data articles** (fixed, prescribed section structure).

* `references.bib`
  Example BibTeX file for managing references.

* `dlh-logo.jpg`
  Journal logo used in headers and title pages.

* `README.md`
  Documentation file (this file).

---

## 🚀 Getting Started (Overleaf)

1. Download or clone this package.
2. Compress the folder into a `.zip` archive (if not already zipped).
3. Go to Overleaf:

   * Click **New Project → Upload Project**
   * Upload the `.zip` file
4. Set the **Main document**:

   * `article.tex` for research articles
   * `dataarticle.tex` for data articles
5. Compile using the default **pdfLaTeX** setting.

---

## ⚙️ Compilation

The templates support all major LaTeX engines:

* pdfLaTeX *(default and recommended on Overleaf)*
* XeLaTeX
* LuaLaTeX

No configuration changes are required. Font compatibility is ensured via the `carlito` package.

---

## ✍️ Writing Your Article

### Research Articles (`article.tex`)

* Flexible section structure
* Authors define their own headings between introduction and conclusion

### Data Articles (`dataarticle.tex`)

* Strict structure required
* Sections must follow the predefined outline in the template

---

## 🧾 Metadata Setup

Article metadata is defined using the `\dlhmeta` command in the preamble. This includes:

* Title
* Author(s)
* Affiliations
* Abstract
* Keywords

Follow the example provided in each template file.

---

## 🆔 ORCID Integration

Add ORCID iDs using the built-in helper:

```
\dlhorcid{0000-0001-2345-6789}
```

Example usage:

```
Jane Q. Historian \dlhorcid{0000-0001-2345-6789}
```

Include this inside the author field of `\dlhmeta`.

---

## 👥 CRediT Contributor Roles

The template includes a `\creditroles` command that generates a table for contributor roles following the CRediT taxonomy.

* **Required** for data articles
* **Optional** for research articles
* Remove the section entirely for single-author submissions if not needed

---

## 📐 Document Layout (Defined in `dlh.cls`)

* Paper size: A4
* Margins: 2.5 cm on all sides
* Consistent typography and spacing
* Styled headings, footers, and metadata blocks
* Integrated journal branding (logo and header layout)

---

## 📚 References

* Managed via BibTeX (`references.bib`)
* Cite using standard LaTeX citation commands
* Bibliography style is predefined in the class file

---

## 🛠 Customization Notes

* Do **not** modify `dlh.cls` unless absolutely necessary
* Keep formatting consistent with journal requirements
* Add packages cautiously to avoid conflicts

---

## ❓ Support

For questions about formatting or submission requirements, consult the journal’s official author guidelines or contact the editorial team.

---

## 📄 License

CC-BY 4.0: C.A. Romein

---

## ✅ Summary

This template package ensures that submissions:

* Follow DLH formatting standards
* Compile smoothly on Overleaf
* Include structured metadata and contributor information

Use the appropriate template and follow the built-in structure for a smooth submission process.
