# Can the viewer switch the captions off?

Three export buttons can all fit the words **자막 포함** (“include captions”). A viewer who wants to hide the text needs to know which one to choose.

[Try the three export modes in your browser](https://cueseoul.minihippo9.chatgpt.site/caption-fit/video-labels?src=github) or run the file test below. The online preview uses a still image. The test creates real MP4 files on your computer.

| Export action | Suggested button in Korean | What to do at 00:01 |
| --- | --- | --- |
| Burn in | 영상에 자막 고정 | Open `fixed.mp4`. “한 장 더 찍을까요?” stays visible even with subtitles off. |
| Embed track | 영상에 자막 트랙 추가 | Open `track.mp4` in a player that supports MP4 timed text. Toggle the Korean track. |
| Export SRT | 자막 파일 따로 저장 | Open `clean.mp4`. Load `words.ko.srt` separately to see the line. |

The line means “Shall we take one more photo?” It runs from 0.5 to 2.5 seconds. All three files have a dark green background and no audio. A player may load matching filenames automatically, so the separate subtitle file uses a different name.

## Run the test

Use a POSIX shell and FFmpeg with the subtitles filter, libass, libx264 and mov_text. Install a font with Korean glyphs if the text appears as boxes. From the root of this repository, run

```sh
sh notes/video-labels/compare.sh
```

The script creates a fresh directory under this folder. It uses only a color source and [one UTF-8 subtitle](camera.ko.srt). It never reads your videos or connects to a server.

To check an export, change to the printed output directory and run

```sh
ffmpeg -v error -i track.mp4 -map 0:s:0 -f srt -
```

You should get one cue back. Changing the filename to `fixed.mp4` should give a missing stream error because the letters are part of the picture.

## What if two speakers start together?

Both sentences came back from our MP4 export, but the first lasted zero milliseconds. [Compare four timing cases and run the test](overlapping-dialogue.md) with a synthetic three-second clip.

## Why these labels?

[Adobe Premiere](https://helpx.adobe.com/kr/premiere/desktop/render-and-export/export-files/export-caption-tracks.html) and [Final Cut Pro](https://support.apple.com/ko-kr/guide/final-cut-pro/ver1d41f8374/mac) describe burn-in in different terms in their Korean guides. For a first-time editor we chose 고정, which tells the user the text stays put. Check your own supported formats before offering an embedded track. These examples use FFmpeg and make no claim about either editor’s MP4 options.

[Compare all five labels and download the review sheet](https://cueseoul.minihippo9.chatgpt.site/caption-fit/video-labels?src=github#sample). It covers transcription and caption generation as well. We offer an optional AI-assisted review of five English controls in Korean for $29 USD, including one revision. Use the private inquiry form on that page. Keep project files and contact information out of public issues.
