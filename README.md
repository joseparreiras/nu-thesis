# 📚 PhD Thesis - Northwestern University TGS-Compliant Dissertation

A LaTeX dissertation template that complies with Northwestern University's TGS (The Graduate School) [formatting requirements](https://www.tgs.northwestern.edu/academic-policies-procedures/dissertation-publication/dissertation-formatting-requirements/). 🎓

## 📋 Overview

This project provides a complete LaTeX dissertation template that enforces TGS formatting requirements including:
- 📄 US Letter paper size with 1" margins
- 🔤 12pt base font size with double spacing
- 📖 Top-right page numbers starting at page 2
- 📑 Proper front-matter ordering
- 🔗 Embedded fonts for PDF compatibility

## 🏗️ Project Structure

```
/
├── main.tex                 # Main document file
├── nu-thesis.cls           # Northwestern TGS-compliant dissertation class
├── preamble/               # LaTeX style files
│   ├── packages.sty        # Package includes and configuration
│   └── math.sty            # Mathematical notation and operators
├── includes/               # Document content
│   ├── abstract.tex        # Abstract section
│   ├── acknowledgements.tex # Acknowledgements section
│   ├── glossaries.tex      # Glossary and acronym definitions
│   ├── references.bib      # Bibliography file
│   └── chapters/           # Chapter content
│       ├── chapter1/
│       │   ├── body.tex    # Chapter 1 main content
│       │   └── appendix.tex # Chapter 1 appendix
│       └── chapter2/
│           ├── body.tex    # Chapter 2 main content
│           └── appendix.tex # Chapter 2 appendix
├── assets/                 # Images and tables
│   ├── images/            # Figure files
│   └── tables/            # Table files
├── build/                 # Compiled output directory
└── scripts/               # Utility scripts
    └── merge_bib.py       # Bibliography merging script
```

## LaTeX Class: nu-thesis.cls

The `nu-thesis.cls` file provides a Northwestern TGS-compliant dissertation class that extends the standard `report` class.

### Key Features

- **Page Layout**: US Letter paper with 1" margins on all sides
- **Typography**: 12pt base font size with double spacing
- **Page Numbers**: Top-right positioning starting from page 2 (title page unnumbered)
- **Front Matter**: Proper ordering of title page, copyright, abstract, acknowledgements, TOC, etc.
- **Bibliography**: Integrated with biblatex using authoryear style
- **Glossaries**: Support for both main glossary and acronyms

### Usage

```latex
\documentclass[12pt]{nu-thesis}
% ... document content
```

### Custom Commands

- `\degreefield{field}`: Set the degree field for the title page
- `\makecopyrightpage`: Generate copyright page
- `\makeabbreviationspage`: Print abbreviations list
- `\makeglossarypage`: Print main glossary
- `\appendixchapter{title}`: Create appendix chapters with proper numbering

## Preamble Files

### packages.sty

Consolidated package includes with document-specific configurations:

**Key Features:**
- Scientific notation and chemical formulas
- Professional table and figure formatting
- Landscape page support and float control
- Supplementary materials support
- Typography micro-adjustments

### math.sty

Comprehensive mathematical notation and operators. Extracted from [Pascal Michaillat](https://github.com/pmichaillat/latex-math)'s template

**Features:**
- Comprehensive mathematical notation and operators
- Derivatives, elasticity, and statistical notation
- Number sets, Greek letters, and mathematical accents
- Optimization operators and probability functions

## 📄 Content Files

### Abstract and Acknowledgements
- Abstract and acknowledgements sections with proper TGS formatting

### 📚 Glossaries
- Glossary and acronym definitions with sample entries
- Usage: `\gls{sample-term}`, `\acrshort{ai}`, `\acrfull{ai}`

### 📖 Chapters
- Consistent structure with main content and appendix material

## 🛠️ Utility Scripts

### merge_bib.py
A Python script for combining multiple .bib files into a single references file.

**Features:**
- 🔍 Finds and merges .bib files
- 🎨 Optional formatting with bibtex-tidy
- 🧹 Optional cleanup of original files
- 📝 Comprehensive logging

**Usage:**
```bash
python scripts/merge_bib.py
```

## 🔨 Compilation

The document should be compiled using XeLaTeX:

```bash
xelatex -output-directory=build main.tex
biber build/main
xelatex -output-directory=build main.tex
xelatex -output-directory=build main.tex
```

The compiled PDF will be generated in the `build/` directory.

## 📦 Dependencies

**LaTeX Packages:** geometry, setspace, graphicx, hyperref, biblatex, glossaries, amsmath, and more

**Python Dependencies:** pydantic, standard library modules

## 📁 File Organization

- **Source files**: LaTeX source in root and `includes/`
- **Assets**: Images in `assets/images/`, tables in `assets/tables/`
- **Build output**: Compiled files in `build/` directory
- **Scripts**: Utility scripts in `scripts/` directory
- **Documentation**: This README.md consolidates all project documentation

## 🤝 Contributing

When making changes:
1. 📁 Follow the established file structure
2. ✅ Maintain [TGS compliance](https://www.tgs.northwestern.edu/academic-policies-procedures/dissertation-publication/dissertation-formatting-requirements/)
3. 📝 Update this README.md for any new features or changes
4. 🔨 Test compilation with XeLaTeX
5. 📦 Ensure all dependencies are properly documented
