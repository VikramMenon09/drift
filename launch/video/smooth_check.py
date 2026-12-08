#!/usr/bin/env python3
"""Jitter check for a push-in clip.
Usage: smooth_check.py clip.mp4 [max_roughness]
Decodes the clip to 480x270 gray (area-averaged, so sub-pixel motion shows up as
smooth intensity change), computes the mean absolute difference between each pair of
consecutive frames, and measures how far each value strays from the mean of its two
neighbours (roughness, relative to the mean motion). Integer-pixel stepping makes the
motion alternate between ~0 and large values, which gives a high roughness.
Exit 0 = smooth, 1 = jittery. Prints the numbers either way."""
import subprocess, sys
clip = sys.argv[1]
limit = float(sys.argv[2]) if len(sys.argv) > 2 else 0.25
W, H = 480, 270
raw = subprocess.run(
    ["/opt/homebrew/bin/ffmpeg", "-v", "error", "-i", clip, "-vf",
     f"scale={W}:{H}:flags=area,format=gray", "-f", "rawvideo", "-"],
    stdout=subprocess.PIPE, check=True).stdout
n = len(raw) // (W * H)
fr = [raw[i * W * H:(i + 1) * W * H] for i in range(n)]
d = [sum(abs(a - b) for a, b in zip(fr[i], fr[i + 1])) / (W * H) for i in range(n - 1)]
lo, hi = int(len(d) * 0.2), int(len(d) * 0.8)       # middle 60% (eased ends move little)
mid = d[lo:hi]
mean = sum(mid) / len(mid)
rough = [abs(d[i] - (d[i - 1] + d[i + 1]) / 2) for i in range(lo, hi)]
r = (sum(rough) / len(rough)) / mean if mean > 0 else 0.0
stalled = sum(1 for x in mid if x < 0.3 * mean)
print(f"frames={n} mean_diff_mid={mean:.4f} min={min(mid):.4f} max={max(mid):.4f} "
      f"roughness={r:.3f} stalled_frames={stalled}")
sys.exit(0 if (r <= limit and stalled == 0) else 1)
