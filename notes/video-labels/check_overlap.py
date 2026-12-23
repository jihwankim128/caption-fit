"""Inspect one MP4 subtitle track round trip. Requires Python 3.9+ and FFmpeg with lavfi color, libx264 and mov_text."""
import os
import re
import subprocess
import tempfile
from pathlib import Path

FIRST = "- 한 장만 더요!"
SECOND = "- 잠깐만요!"
# Synthetic dialogue. Times are integer milliseconds.
CASES = {
    "separate": [(500, 1700, FIRST), (1700, 2900, SECOND)],
    "overlap":  [(500, 2500, FIRST), (1700, 2900, SECOND)],
    "together": [(500, 2500, FIRST), (500, 2500, SECOND)],
    "two lines": [(500, 2500, FIRST + "\n" + SECOND)],
}
STAMP = re.compile(r"(\d{2}):([0-5]\d):([0-5]\d),(\d{3})")


def milliseconds(value):
    match = STAMP.fullmatch(value)
    if not match:
        raise ValueError("Invalid SRT timestamp")
    h, m, s, ms = map(int, match.groups())
    return ((h * 60 + m) * 60 + s) * 1000 + ms


def stamp(ms):
    seconds, remainder = divmod(ms, 1000)
    minutes, seconds = divmod(seconds, 60)
    hours, minutes = divmod(minutes, 60)
    return f"{hours:02}:{minutes:02}:{seconds:02},{remainder:03}"


def serialize(rows):
    return "\n".join(
        f"{i}\n{stamp(start)} --> {stamp(end)}\n{text}\n"
        for i, (start, end, text) in enumerate(rows, 1)
    )


def parse(raw):
    # Only the plain UTF-8 SRT produced by this example.
    decoded = raw.decode("utf-8-sig").replace("\r\n", "\n").strip()
    if not decoded:
        return []
    rows = []
    for block in re.split(r"\n\n+", decoded):
        index, timing, text = block.split("\n", 2)
        if not index.isdigit() or not text.strip():
            raise ValueError("Incomplete subtitle")
        start, end = timing.split(" --> ")
        rows.append((milliseconds(start), milliseconds(end), text))
    return rows


def inspect(source, result):
    issues = []
    if len(source) != len(result):
        issues.append(f"cue count {len(source)} to {len(result)}")
    for number, (start, end, text) in enumerate(result, 1):
        if end <= start:
            issues.append(f"cue {number} has no positive duration")
        if number <= len(source):
            old_start, old_end, old_text = source[number - 1]
            if (old_start, old_end) != (start, end):
                issues.append(f"cue {number} timing changed")
            if old_text != text:
                issues.append(f"cue {number} text changed")
    return issues


def run(ffmpeg, folder, *args):
    return subprocess.run(
        [ffmpeg, "-hide_banner", "-nostdin", "-loglevel", "error", "-n", *args],
        cwd=folder, stdout=subprocess.PIPE, check=True, timeout=30,
    ).stdout


def measure(ffmpeg, directory):
    run(ffmpeg, directory, "-f", "lavfi", "-i",
        "color=c=0x193D34:s=320x180:r=24:d=3", "-an", "-c:v", "libx264",
        "-pix_fmt", "yuv420p", "blank.mp4")
    results = {}
    for index, (label, source) in enumerate(CASES.items()):
        track = f"test-{index}.srt"
        output = f"test-{index}.mp4"
        (Path(directory) / track).write_bytes(serialize(source).encode("utf-8"))
        run(ffmpeg, directory, "-i", "blank.mp4", "-i", track,
            "-map", "0:v:0", "-map", "1:s:0", "-c:v", "copy",
            "-c:s", "mov_text", "-metadata:s:s:0", "language=kor", output)
        raw = run(ffmpeg, directory, "-i", output, "-map", "0:s:0", "-f", "srt", "-")
        results[label] = parse(raw)
    return results


def main():
    ffmpeg = os.environ.get("FFMPEG") or "ffmpeg"
    if os.path.dirname(ffmpeg):
        ffmpeg = str(Path(ffmpeg).resolve())
    with tempfile.TemporaryDirectory() as folder:
        print(run(ffmpeg, folder, "-version").decode().splitlines()[0])
        results = measure(ffmpeg, folder)
    controls_ok = True
    for label, result in results.items():
        issues = inspect(CASES[label], result)
        print(f"\n{label}  {' / '.join(issues) or 'unchanged'}")
        for start, end, text in result:
            print(f"  {start:4} to {end:4} ms  ({end-start:4} ms)  {text.replace(chr(10), ' / ')}")
        if label in ("separate", "two lines") and issues:
            controls_ok = False
    # The two middle cases are observations. Implementations may differ.
    if not controls_ok:
        raise SystemExit("A control changed. Check the FFmpeg version and output.")


if __name__ == "__main__":
    main()
