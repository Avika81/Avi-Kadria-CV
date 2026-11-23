#!/usr/bin/env bash
# Builds every document in src/ into build/ and copies the finished PDFs to the repository root.
#
# Requirements: sudo apt install latexmk texlive-xetex texlive-bibtex-extra biber texlive-fontsextra
# Clean build: rm -rf build
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
BUILD="$ROOT/build"
cd "$ROOT/src"

# The CVs use russell.cls, which needs xelatex; the Fulbright project statement
# needs xelatex for Times New Roman
latexmk -xelatex -interaction=nonstopmode -outdir="$BUILD" \
  resume.tex resume_no_publications.tex publications.tex Avi_Kadria_Fulbright_CV.tex \
  Fulbright_Research_Plan.tex

# The cover letter, research plan, and Fulbright bibliography are plain pdflatex documents
latexmk -pdf -interaction=nonstopmode -outdir="$BUILD" \
  "Cover Letter.tex" "Research Plan.tex" Fulbright_Bibliography.tex

cp "$BUILD/resume.pdf"                  "$ROOT/Avi_Kadria_CV.pdf"
cp "$BUILD/resume_no_publications.pdf"  "$ROOT/Avi_Kadria_CV_No_Publications.pdf"
cp "$BUILD/publications.pdf"            "$ROOT/Avi_Kadria_Publications.pdf"
cp "$BUILD/Avi_Kadria_Fulbright_CV.pdf" "$ROOT/Avi_Kadria_Fulbright_CV.pdf"
cp "$BUILD/Cover Letter.pdf"            "$ROOT/Avi_Kadria_Cover_Letter.pdf"
cp "$BUILD/Research Plan.pdf"           "$ROOT/Avi_Kadria_Research_Plan.pdf"
cp "$BUILD/Fulbright_Research_Plan.pdf" "$ROOT/Avi_Kadria_Fulbright_Research_Plan.pdf"
cp "$BUILD/Fulbright_Bibliography.pdf"  "$ROOT/Avi_Kadria_Fulbright_Bibliography.pdf"
