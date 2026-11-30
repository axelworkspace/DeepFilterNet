#!/usr/bin/env bash
# Natib Studio first pass, step 2: remove background noise from a clip's audio.
# Usage: natib-clean.sh <clip or audio file>   ->   writes <name>_clean.wav next to it
# DeepFilterNet needs 48 kHz WAV, so the audio is extracted with ffmpeg first.
# Uses the deep-filter binary if installed, otherwise the deepFilter Python CLI.
set -euo pipefail
in="${1:?Usage: natib-clean.sh <clip>}"
[ -f "$in" ] || { echo "Not a file: $in" >&2; exit 1; }
command -v ffmpeg >/dev/null || { echo "ffmpeg is not installed (brew install ffmpeg)" >&2; exit 1; }
dir=$(dirname "$in"); base=$(basename "${in%.*}"); out="$dir/${base}_clean.wav"
[ -e "$out" ] && { echo "Already exists, not overwriting: $out" >&2; exit 1; }
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
ffmpeg -hide_banner -loglevel error -i "$in" -vn -ac 1 -ar 48000 -c:a pcm_s16le "$tmp/$base.wav"
if command -v deep-filter >/dev/null; then deep-filter --compensate-delay -o "$tmp/out" "$tmp/$base.wav" >/dev/null
elif command -v deepFilter >/dev/null; then deepFilter "$tmp/$base.wav" --output-dir "$tmp/out" >/dev/null
else echo "DeepFilterNet is not installed. Get deep-filter from the releases page or: pip install deepfilternet" >&2; exit 1; fi
res=$(ls -t "$tmp/out"/*.wav 2>/dev/null | head -1)
[ -n "$res" ] || { echo "DeepFilterNet produced no file" >&2; exit 1; }
mv "$res" "$out"; echo "Clean audio: $out"
echo "Listen before using it. If voices sound thin, use Premiere Enhance Speech V1 instead (V2 only if needed: 2 credits/min)."
