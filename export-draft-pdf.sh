#!/usr/bin/env bash
set -euo pipefail

latexmk -pdf -r .latexmkrc draft.tex
