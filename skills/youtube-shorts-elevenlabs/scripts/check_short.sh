#!/usr/bin/env bash
# Pre-upload checks for a Short: size, aspect, duration, audio, captions.
# Usage: check_short.sh <video.mp4> <captions.srt>
# Env:   MIN_SECONDS (default 5)  MAX_SECONDS (default 60)  MAX_CAPTION_CHARS (default 42)
# Confirm the current YouTube Shorts length rules yourself before upload; set MAX_SECONDS from your brief.
set -uo pipefail
v="${1:?video}"; srt="${2:?srt}"
min="${MIN_SECONDS:-5}"; max="${MAX_SECONDS:-60}"; maxc="${MAX_CAPTION_CHARS:-42}"
fail=0
ok(){ echo "PASS  $*"; }; bad(){ echo "FAIL  $*"; fail=1; }

IFS=, read -r w h < <(ffprobe -v error -select_streams v:0 -show_entries stream=width,height -of csv=p=0 "$v")
dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$v")
[[ "$w" == 1080 && "$h" == 1920 ]] && ok "frame ${w}x${h} (9:16)" || bad "frame is ${w}x${h}, expected 1080x1920"
awk -v d="$dur" -v lo="$min" -v hi="$max" 'BEGIN{exit !(d>=lo && d<=hi)}' \
  && ok "duration ${dur}s within ${min}-${max}s" || bad "duration ${dur}s outside ${min}-${max}s"
ffprobe -v error -select_streams a:0 -show_entries stream=codec_name -of csv=p=0 "$v" | grep -q . \
  && ok "audio track present" || bad "no audio track"

if [[ -s "$srt" ]]; then
  ok "captions file present"
  long=$(grep -vE '^[0-9]+$|-->|^$' "$srt" | awk -v m="$maxc" 'length($0)>m{c++} END{print c+0}')
  [[ "$long" -eq 0 ]] && ok "no caption line longer than ${maxc} characters" || bad "$long caption line(s) longer than ${maxc} characters"
  last=$(grep -- '-->' "$srt" | tail -1 | sed -E 's/.*--> *([0-9:,]+).*/\1/' | awk -F'[:,]' '{print $1*3600+$2*60+$3+$4/1000}')
  awk -v l="${last:-0}" -v d="$dur" 'BEGIN{exit !(l<=d+0.5)}' \
    && ok "last caption ends at ${last}s, inside the video" || bad "last caption (${last}s) runs past the video (${dur}s)"
else
  bad "captions file missing or empty"
fi
exit $fail
