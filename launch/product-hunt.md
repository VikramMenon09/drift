# Drift: Product Hunt launch kit

Limits below come from the Product Hunt help center (accessed 2026-12-07). Counts are characters, spaces included.

## 1. Name (limit 40) and tagline options (limit 60 each)

Name: Drift (5)

Pick one. The first is the plainest; the second says the most.

1. Near-black live wallpapers for your Mac (39)
2. Nine near-black live wallpapers that pause when covered (55)
3. Near-black live wallpapers, free, from your menu bar (52)

## 2. Description (limit 500)

Drift is a free, open-source menu bar app for macOS 13+ with nine live wallpapers, each a small Metal shader: Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel and Cubes. They're near-black, so they sit quietly behind your windows. Drawn at 30 fps and paused when the desktop is covered or in Low Power Mode. Animated or Still, Start at login, no Dock icon. Try all nine in a browser first. MIT licensed. The download isn't notarized, so first launch needs Open Anyway.

(479 characters)

## 3. Suggested topics (3)

Mac, Open Source, Design Tools. (confirm in PH's picker)

## 4. Links

- **Website:** https://drift-green-zeta.vercel.app
- **GitHub repo:** https://github.com/VikramMenon09/drift
- **Download:** https://github.com/VikramMenon09/drift/releases/latest/download/Drift.dmg
- **Pricing:** Free (MIT)
- **Maker:** "I made this" (no hunter needed)

## 5. Maker comment (limit 5,000; this one is 1,386 characters)

Post this as the first comment as soon as the page is live.

> Hi, I'm Vikram. I built Drift because I wanted to make my Mac look nice while using AI.
>
> Drift is a menu bar app for macOS 13 and up with nine live wallpapers: Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel and Cubes. Each one is a small Metal shader. It draws at 30 fps and pauses when something covers the desktop. There's an Animated toggle (off draws one still frame) and Start at login, and no Dock icon.
>
> By near-black I mean it literally. The tests check every design, and at 320x200 the average brightness runs from 2 to 14 out of 255. That's under 6% of white.
>
> If you'd rather see it before installing anything, there's a browser version at https://drift-green-zeta.vercel.app. Press 1 to 9 to switch designs, F for fullscreen, or link straight to one, like #tunnel.
>
> Version 1.0 adds a Pause in Low Power Mode toggle (on by default) and a universal build, so it runs on Apple silicon and Intel.
>
> The limits, so you hear them from me. The download isn't notarized, so on first launch you'll need System Settings › Privacy & Security › Open Anyway (or one xattr command, in the README). It's Mac only. And there's no custom colour yet; the tint is fixed. It's free and MIT licensed, and the source is on GitHub.
>
> One question: if you ran this on a second monitor all day, which of the nine would you keep, and which would you cut?
>
> I'll be in the comments all day.

## 6. Gallery (1270x760, at least 1 required, 3 or more recommended)

All files are in `launch/assets/`. Gallery-2 and gallery-4 are renders of the shaders. Gallery-1 and gallery-3 are real screen captures of Drift 1.0.0 on macOS 27, with the real menu bar and menu. Gallery-5 is a real Chrome window capture of the live site.

1. `gallery-1.png`: Silk with the tagline over it. Caption: "Silk, one of nine near-black designs."
2. `gallery-2.png`: The 3x3 grid. Caption: "All nine designs: Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel, Cubes."
3. `gallery-3.png`: The menu bar picker, with Rings behind it. Caption: "Pick a design from the menu bar. No Dock icon."
4. `gallery-4.png`: Orbits, full frame. Caption: "Orbits. Drift pauses when your desktop is covered, and in Low Power Mode."
5. `gallery-5.png`: The browser demo, on Waves. Caption: "Try all nine in your browser first. Press 1 to 9."
6. Logo: `launch/assets/logo-240.png` (240x240, max 2 MB).

## 7. Demo video (45 s, 1920x1080, 60 fps)

`launch/assets/drift-demo.mp4`, built by `launch/video/make-video.sh`. Every wallpaper frame comes from Drift's own renderer at exact timestamps, so the motion is smooth (no screen-recording stutter). The menu and browser shots are the real screen captures from `launch/assets/raw/`. No audio.

Upload it to YouTube (unlisted is fine) and paste the link; PH takes video by link.

- 0 to 6 s: Fade in on Silk, with the Drift wordmark.
- 6 to 29 s: All nine designs, about 2.9 s each, with crossfades and each design's name and one-line description.
- 29 to 33 s: The real menu bar picker over Rings. "Pick one from the menu bar. No Dock icon."
- 33 to 37 s: The real browser demo. "Try all nine in your browser first."
- 37 to 40 s: "Free · open source · macOS 13+" and the install steps.
- 40 to 45 s: End card with the tagline and the URL, then fade to black.

To rebuild after a change: `bash launch/video/make-video.sh` (about 8 minutes; needs Drift in /Applications and ffmpeg).

## 8. Launch-day checklist

Every outward-facing step needs your OK first.

Before scheduling:

- [x] Push the `launch-prep` branch and tag v1.0.0 on it; the release workflow builds a draft release (done 2026-12-07)
- [x] Publish the draft GitHub Release, so the Download button's `releases/latest/download/Drift.dmg` link works (done 2026-12-07)
- [x] Then merge to main and push (this triggers the Vercel production deploy of the new landing page) (done 2026-12-07)
- [ ] Optional: $99 Apple Developer Program and notarization **[NEEDS USER OK]**
- [ ] Optional: Homebrew tap **[NEEDS USER OK]**
- [ ] Clean-account QA on a fresh macOS user: first launch, multiple displays, sleep and wake, Spaces, full-screen apps, Start at Login
- [x] Make the demo video (`launch/assets/drift-demo.mp4`) and replace gallery-5 with a real browser capture
- [ ] Upload the video **[NEEDS USER OK]**
- [x] Fill or remove every `[TODO]` in this file
- [ ] Schedule the PH post 1 to 30 days ahead at 12:01 AM PT (from 2026-12-07 the latest date is 2027-01-06) **[NEEDS USER OK]**

On launch day:

- [ ] Post the maker comment once the page is live
- [ ] Social posts **[NEEDS USER OK]**
- [ ] Deploy the "Featured on PH" badge, if Drift is featured **[NEEDS USER OK]**
- [ ] Be present all day and reply to every comment, including the critical ones
- [ ] Never ask for upvotes. Ask for feedback.

## 9. PH rules to remember

Checked against the PH help center, accessed 2026-12-07.

- Launches go live at 12:01 AM PT.
- Schedule 1 to 30 days ahead.
- Weekends are quieter.
- Featuring is editorial (Useful, Novel, High Craft, Creative).
- Never ask for upvotes.
- Limits: tagline 60, description 500, logo 240x240, gallery 1270x760.
