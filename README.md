# Drift

Free, open-source live wallpapers for macOS: nine near-black Metal shaders, switched from the menu bar.

![Drift: the Tunnel design, with the title over it](launch/assets/cinematic/tunnel-2560.png)

![Nine designs: Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel and Cubes](launch/assets/gallery-2.png)

## Try it in your browser

[drift-green-zeta.vercel.app](https://drift-green-zeta.vercel.app) runs all nine designs in any browser with WebGL2. Press 1 to 9 to switch and F for fullscreen. To link straight to one, add its name: [`#tunnel`](https://drift-green-zeta.vercel.app/#tunnel).

## Download

[Drift.dmg](https://github.com/VikramMenon09/drift/releases/latest/download/Drift.dmg) for macOS 13 or later. It's a universal build, so it runs on Apple silicon and Intel. Open the DMG and drag Drift to Applications.

## First launch

Drift is ad-hoc signed but not notarized, so macOS will refuse to open it the first time. Open Drift once, then go to System Settings › Privacy & Security and click Open Anyway. Or skip the clicking and run this in Terminal:

```sh
xattr -dr com.apple.quarantine /Applications/Drift.app
```

You only do this once.

## Using Drift

Drift has no Dock icon. Click the moon in the menu bar.

- **The nine designs:** Silk, Rings, Dots, Honeycomb, Waves, Facets, Orbits, Tunnel and Cubes. Your pick is remembered.
- **Animated:** on draws 30 fps. Off draws one still frame.
- **Start at login:** needs Drift to be in your Applications folder.
- **Pause in Low Power Mode:** on by default. Drift holds the current frame while Low Power Mode is on.
- **About Drift, Drift Website…, Check for Updates…:** the last one opens the GitHub releases page.
- **Quit Drift**

Drift also stops drawing whenever something covers the desktop.

## FAQ

**Does it change my lock screen?** No. Drift sits behind your desktop icons. The lock screen keeps your system wallpaper.

**What about multiple displays?** It opens one window per screen and rebuilds them when you plug in or unplug a display. Every screen shows the same design.

**What does it do to my battery?** I haven't measured it, so I won't give you a number. What I can say is what it does to save work: 30 fps, nothing drawn while the desktop is covered, a single frame when Animated is off, and a pause in Low Power Mode.

**How do I uninstall it?** Turn off Start at login, choose Quit Drift, then delete Drift from Applications.

## Build from source

You need macOS 13+, the Xcode Command Line Tools, python3 and Node 22+ (the last two only for the tests).

```sh
./build.sh              # universal build/Drift.app
./scripts/package.sh    # dist/Drift.dmg, a zip and SHA256SUMS
bash tests/run.sh       # every design renders and stays near-black
```

The tests check that each design renders and that its average brightness stays low (2 to 14 out of 255 at 320×200).

Two command-line flags work on the built binary:

```sh
build/Drift.app/Contents/MacOS/Drift --list
build/Drift.app/Contents/MacOS/Drift --snapshot out.png 1920 1080 4 6   # width height time style
```

The width, height, time and style are optional. `--list` prints each design's index and name.

Forks with an Apple Developer account can sign and notarize: set `SIGN_ID` for `./build.sh`, then run `scripts/notarize.sh` after packaging (it reads either `NOTARY_PROFILE` or `NOTARY_KEY_ID`, `NOTARY_ISSUER_ID` and `NOTARY_KEY_PATH`). The official DMG isn't built this way.

The web version is a static page in [`web/`](web) with no build step. Its GLSL shaders are ports of the Metal ones in `main.swift`.

## License

MIT. See [LICENSE](LICENSE).
