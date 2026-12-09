# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users
Mac users who keep AI chats, terminals and editors open all day and want a calm, good-looking desktop behind them. They visit the site to see the wallpapers move before installing anything.

## Product Purpose
Drift is a free, open-source (MIT) macOS menu bar app with nine near-black live wallpapers, each a small Metal shader. The website (`web/`) runs the same nine designs in WebGL so a visitor can try them in the browser, then download the DMG. Success: a visitor tries a few designs and downloads.

## Positioning
The wallpapers are near-black on purpose (the brightest design averages 14 out of 255), so they sit behind windows without fighting them. The site is the demo: the real shaders run in the page.

## Operating Context
Visitors arrive from Product Hunt, GitHub and shared links, on desktop and phone. On a phone the demo still runs, but the download only makes sense on a Mac.

## Capabilities and Constraints
- Nine designs: Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel, Cubes.
- macOS 13 or later, Apple silicon or Intel.
- Not notarized by Apple: the first launch needs Open Anyway in System Settings › Privacy & Security, or the `xattr` command in the install help.
- Pauses when something covers the desktop or in Low Power Mode. No Dock icon; lives in the menu bar (moon icon).
- Web demo controls: picker, ← → and 1–9 to switch, space to pause, F for fullscreen, H to hide, `#design` in the URL.
- Static site (plain HTML/CSS/ES modules), deployed by Vercel from `main`.

## Brand Commitments
- Name: Drift. Icon: a crescent moon.
- Voice: plain and short, written by the maker (Vikram). No hype.

## Evidence on Hand
- The live shaders themselves (`web/shaders.js`), the app, the GitHub repo (github.com/VikramMenon09/drift), the v1.0.0 release.
- No user counts, testimonials, press or customer logos exist. Never invent them.

## Product Principles
1. Show the wallpaper, don't describe it.
2. Stay out of the way, on the desktop and on the page.
3. Be straight about the catch (not notarized) instead of hiding it.

## Accessibility & Inclusion
Respect `prefers-reduced-motion` (the demo starts paused). All controls keyboard-reachable with visible focus.
