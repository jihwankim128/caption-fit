#!/bin/sh
# Run with "sh compare.sh" next to camera.ko.srt. Writes only into a new directory.
set -eu
cd "$(dirname "$0")"
ff=${FFMPEG:-ffmpeg}
test -r camera.ko.srt
command -v "$ff" >/dev/null
out=$(mktemp -d ./caption-test.XXXXXX)
render() {
  "$ff" -hide_banner -loglevel warning -nostdin -n "$@"
}
# A plain slate makes it easy to tell letters from picture content.
render -f lavfi -i 'color=c=0x193D34:s=960x540:r=24:d=3' -an -c:v libx264 \
  -pix_fmt yuv420p "$out/clean.mp4"
cp camera.ko.srt "$out/words.ko.srt"
render -i "$out/clean.mp4" -i camera.ko.srt -map 0:v:0 -map 1:s:0 \
  -c:v copy -c:s mov_text -metadata:s:s:0 language=kor "$out/track.mp4"
render -i "$out/clean.mp4" \
  -vf "subtitles=camera.ko.srt:force_style='FontSize=24,Alignment=2,MarginV=40,Outline=1'" \
  -c:v libx264 -pix_fmt yuv420p "$out/fixed.mp4"
printf 'Open the three videos in %s. Check at 00:01.\n' "$out"
