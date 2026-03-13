#!/usr/bin/env bash
set -euo pipefail

tmp_file="$(mktemp /tmp/f30-aims-docx.XXXXXX.tex)"
trap 'rm -f "$tmp_file"' EXIT

awk '
{
  if ($0 ~ /^\\input\{[^}]+\}$/) {
    file = $0
    sub(/^\\input\{/, "", file)
    sub(/\}$/, "", file)
    while ((getline line < file) > 0) {
      print line
    }
    close(file)
    next
  }
  print
}
' aims.tex > "$tmp_file"

pandoc "$tmp_file" \
  --from=latex \
  --to=docx \
  --citeproc \
  --bibliography=refs/f30.bib \
  --csl=vancouver.csl \
  --output=aims.docx \
  --reference-doc=reference.docx
