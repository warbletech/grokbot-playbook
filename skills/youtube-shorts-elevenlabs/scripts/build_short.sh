#!/usr/bin/env bash
# Assemble a vertical 1080x1920 Short from a background (image or video), a voiceover and captions.
# Usage: build_short.sh <background.(png|jpg|mp4)> <voiceover.(mp3|wav|m4a)> <captions.srt> <out.mp4> [music.mp3]
# Optional music is mixed quietly under the voiceover. Requires ffmpeg with libass (for burned-in captions).
set -euo pipefail
bg="${1:?background}"; vo="${2:?voiceover}"; srt="${3:?captions.srt}"; out="${4:?out.mp4}"; music="${5:-}"
dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$vo")
style="FontName=DejaVu Sans,FontSize=14,Bold=1,PrimaryColour=&H00FFFFFF&,OutlineColour=&H00000000&,BorderStyle=1,Outline=3,Alignment=2,MarginV=260"
vf="scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,setsar=1,subtitles='${srt}':force_style='${style}',format=yuv420p"
case "${bg,,}" in
  *.png|*.jpg|*.jpeg) vin=(-loop 1 -t "$dur" -i "$bg") ;;
  *)                  vin=(-stream_loop -1 -t "$dur" -i "$bg") ;;
esac
if [[ -n "$music" ]]; then
  ffmpeg -y -v error "${vin[@]}" -i "$vo" -stream_loop -1 -i "$music" \
    -filter_complex "[0:v]${vf}[v];[2:a]volume=0.12[m];[1:a][m]amix=inputs=2:duration=first:dropout_transition=0[a]" \
    -map "[v]" -map "[a]" -t "$dur" -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 192k -movflags +faststart "$out"
else
  ffmpeg -y -v error "${vin[@]}" -i "$vo" -vf "$vf" -map 0:v -map 1:a -t "$dur" \
    -c:v libx264 -crf 18 -preset medium -c:a aac -b:a 192k -movflags +faststart "$out"
fi
echo "wrote $out (${dur}s)"
