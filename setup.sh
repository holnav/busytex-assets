#!/usr/bin/env bash
# BusyTeX 엔진 파일 준비 스크립트
#
# TeXlyre가 GitHub Releases에 공개한 공식 압축 파일을 내려받아 체크섬을 확인한 뒤,
# LaTeX 미리보기에 필요한 파일만 busytex/ 폴더에 "수정 없이" 복사한다.
#
# 사용법:  GitHub Actions(.github/workflows/deploy.yml)가 배포할 때마다 자동으로 실행한다.
#          내 컴퓨터에서 시험할 때는 ./setup.sh
# 필요:    curl, tar, awk, shasum(또는 sha256sum), 임시 디스크 공간 약 1.5GB
set -euo pipefail

VERSION="1.4.1"
RELEASE_TAG="assets-v${VERSION}"
ARCHIVE="busytex-assets.tar.gz"
URL="https://github.com/TeXlyre/texlyre-busytex/releases/download/${RELEASE_TAG}/${ARCHIVE}"
# GitHub 릴리스에 공개된 SHA-256 (2026-10-16 게시)
SHA256="4f63731fe4ec9238d877846074ab424350add6f6e956944def389e6752d2c78b"

# 미리보기에 필요한 파일 (texlive-recommended/extra는 100MB를 넘어 GitHub에 올릴 수 없으므로 제외.
# 빠진 패키지는 TeX Live 서버에서 필요할 때 받는다.)
FILES=(
  busytex.js busytex.wasm
  busytex_worker.js busytex_pipeline.js busytex_biber.js
  biber.js biber.wasm biber.data
  texlive-basic.js texlive-basic.data
)
LIMIT=$((100 * 1024 * 1024))   # GitHub 파일당 한도

cd "$(dirname "$0")"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "▶ 내려받는 중: $URL (약 522MB)"
curl -fL --retry 3 -o "$TMP/$ARCHIVE" "$URL"

echo "▶ 체크섬 확인"
if command -v shasum >/dev/null; then ACTUAL=$(shasum -a 256 "$TMP/$ARCHIVE" | cut -d' ' -f1)
else ACTUAL=$(sha256sum "$TMP/$ARCHIVE" | cut -d' ' -f1); fi
if [ "$ACTUAL" != "$SHA256" ]; then
  echo "✖ 체크섬이 다릅니다. 파일이 손상됐거나 바뀌었습니다." >&2
  echo "  기대: $SHA256" >&2
  echo "  실제: $ACTUAL" >&2
  exit 1
fi

echo "▶ 압축 푸는 중"
mkdir -p "$TMP/x"
tar -xzf "$TMP/$ARCHIVE" -C "$TMP/x"

rm -rf busytex
mkdir -p busytex
for f in "${FILES[@]}"; do
  src=$(find "$TMP/x" -type f -name "$f" -print -quit)
  if [ -z "$src" ]; then echo "✖ 압축 파일에서 $f 을(를) 찾지 못했습니다." >&2; exit 1; fi
  size=$(wc -c < "$src" | tr -d ' ')
  if [ "$size" -ge "$LIMIT" ]; then echo "✖ $f 가 100MB를 넘어 GitHub에 올릴 수 없습니다 ($size bytes)." >&2; exit 1; fi
  cp "$src" "busytex/$f"
  printf '  %-22s %6.1f MB\n' "$f" "$(awk -v s="$size" 'BEGIN { printf "%.1f", s / 1048576 }')"
done

# 압축 파일 안의 라이선스·고지 파일도 함께 보관
mkdir -p busytex/licenses
find "$TMP/x" -maxdepth 4 -type f \( -iname 'LICENSE*' -o -iname 'NOTICE*' -o -iname 'COPYING*' \) | while read -r l; do
  cp "$l" "busytex/licenses/$(echo "${l#$TMP/x/}" | tr '/' '_')"
done

# 버전·출처 기록 (각 파일의 SHA-256 포함)
{
  echo "{"
  echo "  \"package\": \"texlyre-busytex\","
  echo "  \"version\": \"${VERSION}\","
  echo "  \"source_archive\": \"${URL}\","
  echo "  \"source_archive_sha256\": \"${SHA256}\","
  echo "  \"modified\": false,"
  echo "  \"files\": {"
  n=${#FILES[@]}; i=0
  for f in "${FILES[@]}"; do
    i=$((i+1))
    if command -v shasum >/dev/null; then h=$(shasum -a 256 "busytex/$f" | cut -d' ' -f1); else h=$(sha256sum "busytex/$f" | cut -d' ' -f1); fi
    sep=","; [ $i -eq $n ] && sep=""
    echo "    \"$f\": \"$h\"$sep"
  done
  echo "  }"
  echo "}"
} > busytex/VERSION.json

echo "✔ 완료: busytex/ 폴더 $(du -sh busytex | cut -f1)"
