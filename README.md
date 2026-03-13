# f30-latex-template

Template repository for drafting an NIH F30 application in LaTeX.

This repo keeps the source simple:

- `draft.tex` assembles the full application from section files in `src/`
- `aims.tex` builds only the Specific Aims page
- `reference.docx` controls the styling of Word exports
- `refs/f30.bib` stores the bibliography
- `vancouver.csl` formats citations for DOCX export
- four root-level scripts export the full draft and the aims page to PDF and DOCX
- `src/` includes stubs for both common F30 narrative sections and optional NIH attachments such as resubmission, vertebrate animals, select agents, resource sharing, and human-subjects-related attachments

## Requirements

Install these tools before using the export scripts:

- `pdflatex`
- `latexmk`
- `biber`
- `pandoc`

## Files

- `draft.tex`
- `aims.tex`
- `src/*.tex`
- `refs/f30.bib`
- `vancouver.csl`
- `export-draft-pdf.sh`
- `export-draft-docx.sh`
- `export-aims-pdf.sh`
- `export-aims-docx.sh`

## Usage

Build the full draft:

```bash
./export-draft-pdf.sh
./export-draft-docx.sh
```

Build the Specific Aims page:

```bash
./export-aims-pdf.sh
./export-aims-docx.sh
```

The scripts write these files in the repository root:

- `draft.pdf`
- `draft.docx`
- `aims.pdf`
- `aims.docx`

## References

The template includes a small example bibliography in `refs/f30.bib`. PDF builds use `biblatex` with `biber`, and DOCX builds use Pandoc citation processing with `vancouver.csl`.
