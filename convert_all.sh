#!/bin/bash
# Convert every .webm in this folder to ProRes 4444 .mov (alpha preserved) for After Effects.
# Usage:  chmod +x convert_all.sh  then  ./convert_all.sh
set -euo pipefail

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "ERROR: ffmpeg not found on PATH."
  echo "Install it with:  brew install ffmpeg   (Mac)"
  echo "             or:  sudo apt install ffmpeg  (Debian/Ubuntu)"
  exit 1
fi

shopt -s nullglob
clips=(*.webm)

if [ ${#clips[@]} -eq 0 ]; then
  echo "No .webm files found in this folder."
  exit 0
fi

for f in "${clips[@]}"; do
  echo "Converting \"$f\" ..."
  ffmpeg -y -i "$f" -c:v prores_ks -profile:v 4444 -pix_fmt yuva444p10le "${f%.webm}.mov"
done

echo "Done. Converted ${#clips[@]} clip(s) to .mov."
