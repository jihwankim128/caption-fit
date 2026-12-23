# Two subtitles went in. One came back with zero time.

A photographer asks for one more shot just as someone says “Wait!” The two Korean lines start together.

```srt
1
00:00:00,500 --> 00:00:02,500
- 한 장만 더요!

2
00:00:00,500 --> 00:00:02,500
- 잠깐만요!
```

We put these lines into one MP4 subtitle track with FFmpeg 9.0 using `mov_text`. We then extracted that track as SRT. Both commands finished successfully. Both sentences came back. The first one ended at the instant it began.

```srt
1
00:00:00,500 --> 00:00:00,500
- 한 장만 더요!
```

## Check the duration after export

We used a three-second silent clip at 24 frames per second and changed only the subtitle file. These are the first cue’s times in milliseconds.

| Input | Before | After | Time lost |
| --- | --- | --- | --- |
| Next cue starts when the first ends | 500–1700 | 500–1700 | 0 ms |
| Next cue starts 800 ms before the first ends | 500–2500 | 500–1700 | 800 ms |
| Both cues start and end together | 500–2500 | 500–500 | 2000 ms |
| Both speakers in one two-line cue | 500–2500 | 500–2500 | 0 ms |

These measurements cover one FFmpeg round trip. Other versions, track formats and player behavior can differ. The test does not isolate which conversion step changed the times.

## A fix for this scene

Both speakers have the same start and end times. Put one line per speaker in a single cue.

```srt
1
00:00:00,500 --> 00:00:02,500
- 한 장만 더요!
- 잠깐만요!
```

Both lines survived for the full two seconds. If the second speaker comes in later, combining them this way would give away the interruption early. Listen to the scene, time each change separately, and check that the lines are readable on a phone.

## Try it locally

Run [check_overlap.py](check_overlap.py) with Python 3.9 or later and an FFmpeg build with the color source, libx264 and mov_text. From the repository root, run

```sh
python3 notes/video-labels/check_overlap.py
```

The script creates the clip and four exports in a temporary directory and deletes them on exit. It needs no network access or source footage. Set the FFMPEG environment variable to the executable path if needed.

The first and last cases are controls. A change in either makes the script exit with an error. Read the middle two results to see how your own build handles overlapping cues. When testing an editor, extract the track from its actual export and compare the cue times, text and line breaks. Watch the moment of interruption in the target player too.

[Check a draft SRT in your browser](https://cueseoul.minihippo9.chatgpt.site/?src=github#check). Trimming an overlap can cut a speaker short. Keep your original, and review any proposed trim before exporting.

CueSeoul also offers [AI-assisted Korean subtitles for English clips up to one minute](https://cueseoul.minihippo9.chatgpt.site/?src=github#demo) for $19 USD. The package includes three Korean titles, a description and one revision.
