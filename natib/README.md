# Natib Studio setup for DeepFilterNet

This fork adds `natib/` only; upstream files are unchanged.

`natib-clean.sh <clip>` extracts the audio at 48 kHz mono, removes background noise and writes `<clip>_clean.wav` next to it. It never overwrites.

## Install (editor Mac, once)
- Easiest: download the `deep-filter` binary for macOS from this repo's Releases page and put it on your PATH.
- Or Python: `pip install torch torchaudio` then `pip install deepfilternet` (gives `deepFilter`).
- ffmpeg is required: `brew install ffmpeg`.

## When not to use it
Music-heavy clips or voices that come out thin: skip it and use Premiere **Enhance Speech V1** (on-device, no credits). V2 only if V1 is not enough.
