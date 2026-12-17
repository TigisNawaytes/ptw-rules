#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

export PATH="$HOME/.local/bin:$HOME/miniconda3/envs/r_env/bin:$PATH"
export QUARTO_CHROMIUM="${QUARTO_CHROMIUM:-/usr/bin/google-chrome}"

BUILD_PDF=false
BUILD_DOCX=false
DO_PUBLISH=false
for arg in "$@"; do
  case "$arg" in
    --pdf)     BUILD_PDF=true ;;
    --docx)    BUILD_DOCX=true ;;
    --all)     BUILD_PDF=true; BUILD_DOCX=true ;;
    --publish) DO_PUBLISH=true ;;
  esac
done

PDF_NAME="CPS-OPR-MP-SOP-603_PTW_Rules_Rev01_ID.pdf"
DOCX_NAME="CPS-OPR-MP-SOP-603_PTW_Rules_Rev01_ID.docx"
TMP_STAGE=$(mktemp -d)
trap 'rm -rf "$TMP_STAGE"' EXIT

if [[ "$BUILD_PDF" == true ]]; then
  echo "📄 Rendering PDF (Typst)..."
  quarto render --to typst
  for f in _book/*.pdf; do
    if [[ -f "$f" ]]; then
      cp "$f" "$TMP_STAGE/$PDF_NAME"
      break
    fi
  done
fi

if [[ "$BUILD_DOCX" == true ]]; then
  echo "📝 Rendering DOCX..."
  quarto render --to docx
  for f in _book/*.docx; do
    if [[ -f "$f" ]]; then
      cp "$f" "$TMP_STAGE/$DOCX_NAME"
      break
    fi
  done
fi

echo "📘 Building Quarto Book (HTML Master): CPS-OPR-MP-SOP-603 Permit To Work Rules..."
quarto render --to html

if [[ -f "$TMP_STAGE/$PDF_NAME" ]]; then
  cp "$TMP_STAGE/$PDF_NAME" "_book/$PDF_NAME"
  mkdir -p "$HOME/agent-output/files" "/mnt/d/agent-output/files"
  cp "$TMP_STAGE/$PDF_NAME" "$HOME/agent-output/files/$PDF_NAME"
  cp "$TMP_STAGE/$PDF_NAME" "/mnt/d/agent-output/files/$PDF_NAME"
fi

if [[ -f "$TMP_STAGE/$DOCX_NAME" ]]; then
  cp "$TMP_STAGE/$DOCX_NAME" "_book/$DOCX_NAME"
fi

MIRROR_DIR="/mnt/d/agent-output/books/ptw-rules"
mkdir -p "$MIRROR_DIR"
cp -r _book/* "$MIRROR_DIR/"

if [[ "$DO_PUBLISH" == true ]]; then
  echo "🚀 Publishing to GitHub Pages (gh-pages)..."
  TMP_GH=$(mktemp -d)
  cp -r _book/* "$TMP_GH/"
  touch "$TMP_GH/.nojekyll"
  (
    cd "$TMP_GH"
    git init -q -b gh-pages
    git add .
    git commit -q -m "Publish PTW Rules SOP-603 ($(date '+%Y-%m-%d %H:%M'))"
    git remote add origin https://github.com/TigisNawaytes/ptw-rules.git
    git push -f origin gh-pages
  )
  rm -rf "$TMP_GH"
  echo "🌐 Live URL: https://tigisnawaytes.github.io/ptw-rules/"
fi

echo ""
echo "✅ Build selesai!"
echo "   HTML : $PROJECT_DIR/_book/index.html"
echo "   D:   : $MIRROR_DIR"
if [[ "$BUILD_PDF" == true ]] || [[ "$BUILD_DOCX" == true ]]; then
  ls -lh _book/*.pdf _book/*.docx 2>/dev/null || true
fi
