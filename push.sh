#!/bin/bash
# Build, check every page has content, commit, push.
set -euo pipefail
cd "$(dirname "$0")"; python3 build.py
for f in docs/*.html; do grep -q http-equiv=\"refresh\" "$f" && continue; [ "$(wc -c <"$f")" -gt 3000 ] || { echo "too small: $f"; exit 1; }; done
export GH_TOKEN=$(gh auth token -u Ami3466)
git add -A
git -c user.name="Amit Elharar" -c user.email="100313966+Ami3466@users.noreply.github.com" commit -q -m "$1" -m "Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>"
git -c credential.helper= -c 'credential.helper=!f(){ echo username=Ami3466; echo password=$GH_TOKEN; }; f' push -q https://github.com/Ami3466/groggybye.git main
