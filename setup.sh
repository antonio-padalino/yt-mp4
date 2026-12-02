#!/bin/zsh
# Installs a private copy of yt-dlp in .venv next to yt-mp4, so it doesn't
# depend on (or touch) a system-wide install. Optional: yt-mp4 also works
# with a yt-dlp on your PATH.
set -euo pipefail
cd "${0:A:h}"
python3 -m venv .venv
.venv/bin/pip install -q -U "yt-dlp[default]"
echo "yt-dlp $(.venv/bin/yt-dlp --version) installed in $PWD/.venv"
