#!/usr/bin/env bash
set -euo pipefail

latexmk -pdf -r .latexmkrc aims.tex
