#!/bin/bash
# upstream（nanaism/yomiyasu）の skill を取り直して skills/yomiyasu を入れ替える。
#
#   scripts/update-yomiyasu.sh          # main の先端に入れ替える
#   scripts/update-yomiyasu.sh <ref>    # タグやコミットを指定する
#
# 写しなので手で直さない（直すと次の更新で消える）。不備は upstream の issue へ。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

REF="${1:-main}"
UPSTREAM=https://github.com/nanaism/yomiyasu.git
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

git clone --quiet "$UPSTREAM" "$WORK/yomiyasu"
git -C "$WORK/yomiyasu" checkout --quiet "$REF"

[ -f "$WORK/yomiyasu/skills/yomiyasu/SKILL.md" ] || { echo "NG: upstream に skills/yomiyasu/SKILL.md が無い"; exit 1; }

rm -rf skills/yomiyasu
cp -R "$WORK/yomiyasu/skills/yomiyasu" skills/yomiyasu

SHA="$(git -C "$WORK/yomiyasu" rev-parse --short=8 HEAD)"
VER="$(sed -n 's/^  version: "\(.*\)"$/\1/p' skills/yomiyasu/SKILL.md | head -1)"
echo "写しました: ${REF} / ${SHA} / v${VER:-不明}"
echo "README.md の「yomiyasu の写し」の版を直してください"
