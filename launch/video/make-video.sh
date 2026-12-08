#!/usr/bin/env bash
# make-video.sh — builds launch/assets/drift-demo.mp4 (1920x1080, 60 fps, ~45 s, no audio).
#
# Every wallpaper frame comes from Drift's real renderer (`Drift --snapshot`), rendered at exact
# timestamps t = start + n/60 and streamed as PNGs through a pipe straight into ffmpeg (nothing
# per-frame ever touches the disk). Text is transparent PNGs from headless Chrome. The two real
# screenshots are only cropped / scaled / faded. Everything is joined in ONE ffmpeg graph with
# eased (smoothstep) crossfades and eased overlay fades, so there are no hard cuts.
#
# Rerunnable: temp dir is wiped at start and removed at the end (also on error).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
FFMPEG=/opt/homebrew/bin/ffmpeg
DRIFT=/Applications/Drift.app/Contents/MacOS/Drift
CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
RAW="$REPO/launch/assets/raw"
OUT="$REPO/launch/assets/drift-demo.mp4"
HERE="$REPO/launch/video"
TMP=/private/tmp/claude-501/s/984493316538/scratchpad/video-tmp
MIN_FREE_GB=2
W=1920; H=1080; FPS=60

free_gb() { df -g /System/Volumes/Data | awk 'NR==2{print $4}'; }
check_disk() {
  local f; f=$(free_gb)
  if [ "$f" -lt "$MIN_FREE_GB" ]; then echo "ABORT: only ${f} GB free (< $MIN_FREE_GB)"; exit 1; fi
}
cleanup() { rm -rf "$TMP"; }
trap cleanup EXIT
echo "== disk before =="; df -g /System/Volumes/Data | tail -1
rm -rf "$TMP"; mkdir -p "$TMP"

# ---------------------------------------------------------------- timeline (seconds)
# Crossfade k starts at O[k] and lasts D[k]; clip k is fully visible from O[k]+D[k] to O[k+1].
#   clip 0 Silk(intro) 1 Rings 2 Dots 3 Honeycomb 4 Waves 5 Facets 6 Orbits 7 Tunnel 8 Cubes
#        9 menu screenshot  10 browser screenshot  11 live Silk (text card, then end card)
NAMES=(Silk Rings Dots Honeycomb Waves Facets Orbits Tunnel Cubes)
BLURBS=(  # one-liners copied verbatim from web/shaders.js
 "Slow black-on-black swirls"
 "Concentric rings, each with a slowly turning arc of light"
 "A grid of dots that swell as two slow waves pass through"
 "Hexagon outlines, single cells glowing on and off"
 "Stacked lines flowing like a ribbon"
 "A field of triangles, each catching the light in turn"
 "Tilted ellipses with small bodies travelling along them"
 "Nested squares, slowly twisting, light pulsing inward"
 "Isometric columns of cubes slowly rising and sinking")
O=(0 6.0 8.9 11.8 14.7 17.6 20.5 23.4 26.3 29.2 33.0 36.8)
D=(0 0.7 0.7 0.7 0.7 0.7 0.7 0.7 0.7 0.8 0.8 0.8)
TOTAL=44.8
# clip length = (end of the next crossfade) - (start of this clip's own crossfade-in)
LEN=()
for i in $(seq 0 11); do
  if [ "$i" -eq 11 ]; then LEN+=("$(awk -v t=$TOTAL -v o=${O[11]} 'BEGIN{printf "%.4f",t-o}')")
  else LEN+=("$(awk -v a=${O[$((i+1))]} -v d=${D[$((i+1))]} -v o=${O[$i]} 'BEGIN{printf "%.4f",a+d-o}')"); fi
done
frames() { awk -v l="$1" -v f=$FPS 'BEGIN{printf "%d", l*f+0.5}'; }

# ---------------------------------------------------------------- text overlays (transparent PNGs)
mk_png() {  # mk_png <name> <body-html>
  cat > "$TMP/$1.html" <<HTML
<!doctype html><meta charset="utf-8"><style>
html,body{margin:0;width:${W}px;height:${H}px;background:transparent;overflow:hidden;
 font-family:-apple-system,"SF Pro Display","SF Pro Text",BlinkMacSystemFont,"Helvetica Neue",sans-serif;
 color:rgba(230,240,255,.92);-webkit-font-smoothing:antialiased}
.lab{position:absolute;left:72px;bottom:72px}
.lab .n{font-size:28px;font-weight:400;letter-spacing:.01em}
.lab .d{margin-top:8px;font-size:20px;font-weight:300;color:rgba(220,230,255,.62)}
.cap{position:absolute;left:72px;bottom:72px;font-size:28px;font-weight:400;letter-spacing:.01em;text-shadow:0 1px 14px rgba(0,0,0,.6)}
.mid{position:absolute;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;text-align:center}
.mid .h{font-size:64px;font-weight:300;letter-spacing:-.005em}
.mid .s{margin-top:26px;font-size:28px;font-weight:300;color:rgba(220,230,255,.62)}
.wm{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;font-size:28px;font-weight:500;
 letter-spacing:.34em;padding-left:.34em;text-transform:uppercase;color:rgba(220,230,255,.62)}
</style><body>$2</body>
HTML
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size=${W},${H} --default-background-color=00000000 \
    --screenshot="$TMP/$1.png" "file://$TMP/$1.html" >/dev/null 2>&1
  [ -s "$TMP/$1.png" ] || { echo "chrome failed for $1"; exit 1; }
}
echo "== text overlays =="
mk_png wordmark '<div class="wm">Drift</div>'
for i in $(seq 0 8); do
  mk_png "label$i" "<div class=\"lab\"><div class=\"n\">${NAMES[$i]}</div><div class=\"d\">${BLURBS[$i]}</div></div>"
done
mk_png cap-menu    '<div class="cap">Pick one from the menu bar. No Dock icon.</div>'
mk_png cap-browser '<div class="cap">Try all nine in your browser first.</div>'
mk_png card '<div class="mid"><div class="h">Free · open source · macOS 13+</div><div class="s">Download, drag to Applications, then Open Anyway once.</div></div>'
mk_png endcard '<div class="mid"><div class="h">Near-black live wallpapers for your Mac</div><div class="s">drift-green-zeta.vercel.app</div></div>'
# the browser still: real screenshot (scaled only) centred on a near-black radial background
cp "$RAW/screen-browser.png" "$TMP/screen-browser.png"
cat > "$TMP/browserbg.html" <<HTML
<!doctype html><meta charset="utf-8"><style>
html,body{margin:0;width:${W}px;height:${H}px;overflow:hidden;background:radial-gradient(ellipse at 50% 40%,#0d0f14,#030304 70%)}
img{position:absolute;left:290px;top:70px;width:1340px;display:block;border-radius:12px;
 box-shadow:0 30px 80px rgba(0,0,0,.7),0 0 0 .5px rgba(230,240,255,.18)}
</style><body><img src="screen-browser.png"></body>
HTML
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
  --window-size=${W},${H} --screenshot="$TMP/browser-still.png" "file://$TMP/browserbg.html" >/dev/null 2>&1
[ -s "$TMP/browser-still.png" ] || { echo "chrome failed for browser still"; exit 1; }
# crop of the real menu screenshot: source x 0..1849, y 0..1040 (16:9, menu bar kept at the top; whole menu stays in frame at full zoom)
"$FFMPEG" -v error -y -i "$RAW/screen-rings-menu.png" -vf "crop=1849:1040:0:0" "$TMP/menu-crop.png"

# ---------------------------------------------------------------- live wallpaper clips
# render_live <clip#> <style> <start-time> -> $TMP/c<clip#>.mp4  (frames piped, never stored)
render_live() {
  local idx=$1 style=$2 t0=$3 n; n=$(frames "${LEN[$idx]}")
  ( for ((k=0;k<n;k++)); do
      "$DRIFT" --snapshot /dev/stdout $W $H "$(awk -v a=$t0 -v k=$k -v f=$FPS 'BEGIN{printf "%.5f",a+k/f}')" "$style" 2>/dev/null || true
    done ) | "$FFMPEG" -v error -y -f image2pipe -framerate $FPS -c:v png -i - \
        -vf "format=yuv420p" -r $FPS -c:v libx264 -crf 12 -preset medium -pix_fmt yuv420p "$TMP/c$idx.mp4"
  local got; got=$("$FFMPEG" -i "$TMP/c$idx.mp4" -map 0:v:0 -c copy -f null - 2>&1 | grep -o 'frame= *[0-9]*' | tail -1 | tr -dc 0-9)
  [ "$got" = "$n" ] || { echo "clip $idx: expected $n frames, got $got"; exit 1; }
  echo "clip $idx (style $style, t0=$t0, ${LEN[$idx]}s, $n frames) done"
}
# (clip index, style, start time). Different start times keep every design mid-motion.
JOBS=("0 0 20" "1 1 24" "2 2 28" "3 3 32" "4 4 36" "5 5 40" "6 6 44" "7 7 48" "8 8 52" "11 0 70")
echo "== rendering live clips (3 at a time) =="
i=0
while [ $i -lt ${#JOBS[@]} ]; do
  check_disk; echo "disk free: $(free_gb) GB"
  for j in 0 1 2; do
    [ $((i+j)) -lt ${#JOBS[@]} ] || break
    set -- ${JOBS[$((i+j))]}
    render_live "$1" "$2" "$3" &
  done
  wait   # (bash 3.2 compatible batch wait; a failed job aborts via the checks below)
  i=$((i+3))
done
for c in 0 1 2 3 4 5 6 7 8 11; do [ -s "$TMP/c$c.mp4" ] || { echo "missing clip $c"; exit 1; }; done

# ---------------------------------------------------------------- push-in clips (menu, browser)
# zoompan only crops on whole source pixels, so even on a 4x lanczos upscale it still shows residual
# jitter (measured roughness 0.25, vs 1.67 for plain 1:1 zoompan). The `perspective` filter instead
# samples the source with CUBIC interpolation at fractional coordinates, evaluated per frame, so the
# zoom is truly sub-pixel: measured roughness ~0.013. Zoom = 1 + 0.04*smoothstep (max 4%).
# smooth_check.py verifies each clip; on failure we fall back to a static hold.
push_in() {  # push_in <clip#> <still.png> <top-anchored 1|0>
  local idx=$1 img=$2 top=$3 n; n=$(frames "${LEN[$idx]}")
  local s="(on/($n-1))"
  local z="(1+0.04*(3*pow($s,2)-2*pow($s,3)))"
  local x0="(W-W/$z)/2" x1="(W-(W-W/$z)/2)" y0 y2
  if [ "$top" = 1 ]; then y0="0"; y2="(H/$z)"                 # keep the menu bar at the top edge
  else y0="(H-H/$z)/2"; y2="(H-(H-H/$z)/2)"; fi              # centred
  local y1=$y0 y3=$y2
  check_disk
  "$FFMPEG" -v error -y -loop 1 -framerate $FPS -i "$img" -vf \
    "scale=$W:$H:flags=lanczos,format=yuv444p,perspective=x0='$x0':y0='$y0':x1='$x1':y1='$y1':x2='$x0':y2='$y2':x3='$x1':y3='$y3':interpolation=cubic:eval=frame,format=yuv420p" \
    -frames:v $n -r $FPS -c:v libx264 -crf 4 -preset medium -pix_fmt yuv420p "$TMP/c$idx.mp4"   # crf 4: static content stays tiny, and x264 noise doesn't pollute the jitter measurement
  if python3 -I "$HERE/smooth_check.py" "$TMP/c$idx.mp4" 0.1; then
    echo "clip $idx push-in: smooth OK"
  else
    echo "clip $idx push-in: JITTER detected, falling back to static hold"
    "$FFMPEG" -v error -y -loop 1 -framerate $FPS -i "$img" -vf "scale=$W:$H:flags=lanczos,format=yuv420p" \
      -frames:v $n -r $FPS -c:v libx264 -crf 12 -preset medium -pix_fmt yuv420p "$TMP/c$idx.mp4"
  fi
}
echo "== push-ins =="
push_in 9  "$TMP/menu-crop.png"      1   # real menu screenshot crop (x0..1849, y0..1040)
push_in 10 "$TMP/browser-still.png"  0   # real browser screenshot on near-black

# ---------------------------------------------------------------- final composite (one graph)
# This ffmpeg has no `curve` option on fade, so every alpha fade is eased by hand: the overlay's alpha
# plane is multiplied by a half-cosine ease (geq on a gray plane = cheap) and merged back (alphamerge).
echo "== final composite =="
check_disk
INPUTS=(); FC=""
for c in $(seq 0 11); do INPUTS+=(-i "$TMP/c$c.mp4"); FC+="[$c:v]fps=$FPS,setpts=PTS-STARTPTS,format=yuv420p[v$c];"; done
# ease(in-start,in-dur,out-start,out-dur) as an expression in T (seconds, from 0)
ease() { echo "(1-cos(PI*clip((T-$1)/$2,0,1)))/2*(1+cos(PI*clip((T-$3)/$4,0,1)))/2"; }
# dim layer (40% black, eased in 0.8..1.8 s into the live-Silk clip) under the text cards
INPUTS+=(-f lavfi -t "${LEN[11]}" -i "color=c=black:s=${W}x${H}:r=$FPS")
FC+="[12:v]format=rgb24,split[dk][dm];[dm]format=gray,geq=lum='255*0.4*(1-cos(PI*clip((T-0.8)/1.0,0,1)))/2'[dmask];"
FC+="[dk][dmask]alphamerge[dim];[v11][dim]overlay=format=auto:shortest=1,format=yuv420p[v11d];"
# eased crossfade chain; P runs 1->0 during an xfade, so A gets weight smoothstep(P)
EASE="A*(P*P*(3-2*P))+B*(1-P*P*(3-2*P))"
prev=v0
for k in $(seq 1 11); do
  src=v$k; [ "$k" -eq 11 ] && src=v11d
  FC+="[$prev][$src]xfade=transition=custom:expr='$EASE':duration=${D[$k]}:offset=${O[$k]}[x$k];"
  prev=x$k
done
# text overlays: <png> <start> <fade-in> <end-of-fade-out> <fade-out>
OVL=()
ov() { OVL+=("$1 $2 $3 $4 $5"); }
ov wordmark 1.0 0.6 3.6 0.6
ov label0   4.0 0.4 5.7 0.4
for k in $(seq 1 8); do
  v=$(awk -v o=${O[$k]} -v d=${D[$k]} 'BEGIN{printf "%.2f",o+d}')            # design has settled
  nxt=${O[$((k+1))]}
  ov "label$k" "$(awk -v v=$v 'BEGIN{printf "%.2f",v+0.3}')" 0.4 "$(awk -v n=$nxt 'BEGIN{printf "%.2f",n-0.15}')" 0.4
done
ov cap-menu    30.4 0.5 32.9 0.5
ov cap-browser 34.2 0.5 36.7 0.5
ov card        37.4 0.6 40.2 0.6
ov endcard     40.0 0.8 44.0 0.6
n_in=13; idx=0
for line in "${OVL[@]}"; do
  set -- $line; png=$1; s=$2; fi=$3; e=$4; fo=$5
  dur=$(awk -v s=$s -v e=$e 'BEGIN{printf "%.3f",e-s}'); fost=$(awk -v d=$dur -v fo=$fo 'BEGIN{printf "%.3f",d-fo}')
  INPUTS+=(-loop 1 -framerate $FPS -t "$dur" -i "$TMP/$png.png")
  E=$(ease 0 $fi $fost $fo)
  FC+="[$n_in:v]format=rgba,split[c$idx][m$idx];[m$idx]alphaextract,geq=lum='lum(X,Y)*($E)'[a$idx];"
  FC+="[c$idx][a$idx]alphamerge,setpts=PTS-STARTPTS+$s/TB[o$idx];"
  FC+="[$prev][o$idx]overlay=enable='between(t,$s,$e)':eof_action=pass:format=auto[y$idx];"
  prev=y$idx; n_in=$((n_in+1)); idx=$((idx+1))
done
# eased fade in from black (0..1 s) and out to black (last 1 s): black layers with eased alpha masks
OUTST=$(awk -v t=$TOTAL 'BEGIN{printf "%.2f",t-1.0}')
for spec in "fin 0 '255*(1+cos(PI*clip(T/1.0,0,1)))/2'" "fout $OUTST '255*(1-cos(PI*clip(T/1.0,0,1)))/2'"; do
  eval "set -- $spec"; nm=$1; st=$2; ex=$3
  INPUTS+=(-f lavfi -t 1.0 -i "color=c=black:s=${W}x${H}:r=$FPS")
  FC+="[$n_in:v]format=rgb24,split[${nm}k][${nm}m];[${nm}m]format=gray,geq=lum='$ex'[${nm}a];"
  FC+="[${nm}k][${nm}a]alphamerge,setpts=PTS-STARTPTS+$st/TB[${nm}o];"
  FC+="[$prev][${nm}o]overlay=enable='between(t,$st,$TOTAL)':eof_action=pass:format=auto[${nm}y];"
  prev=${nm}y; n_in=$((n_in+1))
done
FC+="[$prev]format=yuv420p[vout]"
"$FFMPEG" -v error -stats -y "${INPUTS[@]}" -filter_complex "$FC" -map "[vout]" -an -t $TOTAL -r $FPS \
  -c:v libx264 -profile:v high -preset slow -crf 14 -pix_fmt yuv420p -movflags +faststart "$OUT"
echo "== output =="
ls -l "$OUT"
"$FFMPEG" -hide_banner -i "$OUT" 2>&1 | grep -E "Duration|Stream" || true
echo "== disk after =="; df -g /System/Volumes/Data | tail -1
