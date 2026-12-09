---
name: Drift
description: Nine quiet, near-black live wallpapers for macOS, shown running in a plain black page.
colors:
  bg: "#000000"
  ink: "#ededed"
  muted: "#a1a1a1"
  line: "#2b2b2b"
  line-strong: "#444444"
  hover: "#161616"
  on: "#1f1f1f"
  dialog-surface: "#0a0a0a"
typography:
  headline:
    fontFamily: "ui-sans-serif, -apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif"
    fontSize: "20px"
    fontWeight: 500
    lineHeight: 1.35
  figure:
    fontFamily: "ui-sans-serif, -apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif"
    fontSize: "30px"
    fontWeight: 400
    lineHeight: 1.2
    fontFeature: "tnum"
  body:
    fontFamily: "ui-sans-serif, -apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif"
    fontSize: "18px"
    fontWeight: 400
    lineHeight: 1.55
  ui:
    fontFamily: "ui-sans-serif, -apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif"
    fontSize: "17px"
    fontWeight: 400
  label:
    fontFamily: "ui-sans-serif, -apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Segoe UI', Roboto, 'Helvetica Neue', sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.45
  mono:
    fontFamily: "ui-monospace, 'SF Mono', Menlo, monospace"
    fontSize: "12px"
    lineHeight: 1.5
rounded:
  focus: "6px"
  field: "12px"
  frame: "16px"
  pill: "999px"
spacing:
  gutter: "20px"
  xs: "4px"
  sm: "12px"
  md: "16px"
  lg: "24px"
  xl: "40px"
  section: "72px"
  column: "600px"
  stage: "880px"
components:
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.bg}"
    typography: "{typography.ui}"
    rounded: "{rounded.pill}"
    padding: "0 24px"
    height: "44px"
  button-primary-hover:
    backgroundColor: "#ffffff"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.ui}"
    rounded: "{rounded.pill}"
    padding: "0 24px"
    height: "44px"
  button-ghost-hover:
    backgroundColor: "{colors.hover}"
  chip:
    backgroundColor: "transparent"
    textColor: "{colors.muted}"
    typography: "{typography.label}"
    rounded: "{rounded.pill}"
    padding: "0 10px"
    height: "36px"
  chip-selected:
    backgroundColor: "{colors.on}"
    textColor: "{colors.ink}"
  icon-button:
    backgroundColor: "transparent"
    textColor: "{colors.muted}"
    rounded: "{rounded.pill}"
    size: "40px"
  nav-link:
    textColor: "{colors.ink}"
    typography: "{typography.ui}"
    padding: "0 12px"
    height: "44px"
  stage-frame:
    backgroundColor: "{colors.bg}"
    rounded: "{rounded.frame}"
  dialog:
    backgroundColor: "{colors.dialog-surface}"
    textColor: "{colors.ink}"
    rounded: "{rounded.frame}"
    padding: "20px 22px 22px"
    width: "460px"
  command-field:
    backgroundColor: "{colors.bg}"
    typography: "{typography.mono}"
    rounded: "{rounded.field}"
    padding: "4px 4px 4px 12px"
---

# Design System: Drift

## Overview

**Creative North Star: "The Dark Room With One Window"**

The page is a black room that stays quiet so the wallpaper can be the only thing moving. Everything that is page (type, buttons, borders) is achromatic and small; the one loud element is the live shader running inside a framed window. The layout borrows a well-known AI tool site's restraint and inverts it to night: a narrow left-aligned column, plain-text navigation, pill buttons, generous black space.

Density is low and the type is modest. The headline is 20px at medium weight, not a hero; the body runs 18px. Color is reserved entirely for the shaders, which bring their own near-black light. Depth comes from hairline borders and a single step of tonal grey, never from shadow or glow.

The page stays out of the way the same way the app does on a desktop.

**Key Characteristics:**
- True black ground, one off-white ink, one muted grey, hairline greys.
- System sans throughout, small sizes, medium weight only for headings and the selected design name.
- Pills everywhere something is pressable: one filled off-white primary, ghost pills for the rest.
- One framed 16:10 stage with a hairline border and 16px corners; it expands into a borderless fullscreen player.
- Line-drawn SVG icons at 1.5 to 1.75 stroke, round caps.

## Colors

A strictly achromatic palette: the only hue on the page comes from the wallpaper itself.

### Primary
- **Off-White Ink** (`ink`): all primary text, nav links, the filled primary pill, the moon mark's stroke, the focus ring. It is both the text color and the one "accent", because it is the brightest thing in the chrome.

### Neutral
- **True Black** (`bg`): page ground, stage letterbox, command field background, text on the primary pill.
- **Muted Grey** (`muted`): secondary copy (requirements line, captions, key hints, fact labels, footer), idle chips and icon buttons, list markers in the dialog.
- **Hairline Grey** (`line-strong`): every visible border (pills, stage frame, dialog, command field, selected chip), the control-bar separator, scrollbar thumb.
- **Faint Line** (`line`): the border of the floating fullscreen control bar only.
- **Hover Wash** (`hover`): background of ghost pills, chips, icon buttons and the dialog close button on hover.
- **Pressed Grey** (`on`): the selected chip's fill and the Copy button's resting fill.
- **Dialog Black** (`dialog-surface`): the install dialog's surface, one step above the page so the modal reads as lifted without a shadow.

### Named Rules
**The Wallpaper Owns Color Rule.** No hue in the page chrome: no accent color, gradient or glow on text, buttons, borders or backgrounds. The live shader canvas is exempt; it is the product, and its light and gradients are the one place color lives.

**The Brightest Is The Button Rule.** Off-white ink at full fill appears once per view, on the primary pill. Its hover goes to pure white (#fff); nothing else gets brighter than ink.

## Typography

**Body Font:** the system UI sans stack (ui-sans-serif, -apple-system, SF Pro Text, Segoe UI, Roboto, Helvetica Neue)
**Mono Font:** ui-monospace, SF Mono, Menlo (the install command only)

**Character:** One family at small sizes, so the page reads like a plain note from the maker rather than a marketing site. Hierarchy comes from weight (500 versus 400) and from ink versus muted grey, not from scale.

### Hierarchy
- **Headline** (500, 20px, 1.35, balanced wrap): the one-sentence statement of what Drift is. Dialog heading uses the same weight at 18px.
- **Figure** (400, 30px, 1.2, tabular numerals; 24px under 560px): the three plain facts.
- **Body** (400, 18px, 1.55, max 62ch): the lede under the headline. Dialog body runs 15px.
- **UI** (400, 17px): nav links and pill buttons; 15px nav under 560px.
- **Label** (400, 14px, 1.45): chips, captions, requirements line, fact labels. Key hints and footer go to 13px. The selected design's name sits above its caption at 16px, weight 500, in ink.
- **Mono** (12px, 1.5): the copyable Terminal command.

### Named Rules
**The Whisper Scale Rule.** Nothing on the page is larger than 30px, and only facts reach that. Headlines stay at 20px or below; emphasis comes from weight 500 and ink color.

## Layout

A single centered column, 600px max, left-aligned text inside it. The page pads from the top with `clamp(40px, 9vh, 96px)` and uses a 20px gutter (respecting the left safe-area inset). The top bar is a full-width row: moon mark left, plain-text nav right, 16px vertical padding.

The live stage breaks out of the column to 880px max, 40px below the pills (32px on phones), with its control area centered under it: caption, then a wrapping bar of icon buttons and chips, then a key-hint line. The facts row returns to the 600px column, 72px below, as three auto-width cells spread with space-between. The footer is pushed to the bottom of a 100dvh flex body with 96px top padding, copyright left and links right.

Rhythm: 4px micro gaps between controls, 12px between pills and control rows, 16px lede gap, 24px fact gaps, 40px and 72px between sections.

Responsive: at 719px or below, or on any no-hover device, the desktop Download links swap for "Get the app" links to the release page. At 560px or below the nav tightens, the GitHub icon hides, key hints hide, and the control bar becomes a grid: prev, play, fullscreen, next on one row and the nine design chips in a three-column grid beneath. Chips grow to 44px tall on touch devices.

Fullscreen: the stage fills the screen with no border or radius, and the controls float as a centered capsule 20px from the bottom that fades out after idle and can be hidden with H. A bare `?ui=0` mode shows only the canvas at full viewport height.

## Elevation & Depth

Flat. There are no box shadows anywhere. Layering is done with one-step tonal surfaces (black page, #0a0a0a dialog, #161616 hover, #1f1f1f selected) and hairline borders. Overlays dim what is behind them with translucent black rather than lifting the front layer: the dialog backdrop is `rgba(0,0,0,0.75)`, the fullscreen control capsule is `rgba(0,0,0,0.78)` with a faint border.

### Named Rules
**The Hairline Not Shadow Rule.** Separation is a 1px grey border or a one-step tonal change. If something needs to stand apart, darken what is behind it; never add a shadow or glow to what is in front.

## Shapes

Two corner languages. Anything pressable is a full pill (999px): primary and ghost buttons, design chips, round icon buttons, the dialog close button. Containers get soft 16px corners: the stage frame and the install dialog; the command field steps down to 12px with a 9px Copy button inside it; the fullscreen control capsule uses 20px. Focus rings use 6px. Borders are always 1px. The moon mark is a line drawing (stroke 1.75, round joins) and every UI icon is a 16px line drawing at stroke 1.5, with the play triangle as the one filled glyph.

## Components

### Buttons
Quiet pills, confident only once.
- **Shape:** full pill (999px), 44px tall, 24px side padding, 17px text.
- **Primary:** off-white ink fill and border, black text. Hover goes to pure white.
- **Ghost:** transparent with a hairline grey border, ink text. Hover adds the hover wash and lifts the border to #666.
- **Focus:** 2px ink outline, 3px offset, 6px radius (shared by every link and button).
- **Motion:** background and border transition 0.2s ease-out; all transitions are removed under reduced motion.

### Chips (design picker)
- **Style:** transparent pill, 36px tall (44px on touch), 10px side padding, 14px muted text, invisible 1px border.
- **State:** hover adds the hover wash and ink text. Selected (`aria-checked`) gets the pressed-grey fill, a hairline border and ink text. The group is a radiogroup with arrow and 1 to 9 key control.

### Icon Buttons
- **Style:** 40px round, muted stroke icon at 16px; hover adds the hover wash and ink color. Pressed states (fullscreen active) switch to ink. Play and pause swap glyphs on `aria-pressed`. A 1px by 18px hairline separator divides navigation from playback controls.

### Navigation
- **Style:** plain-text links at 17px in ink, 44px hit areas, 12px padding, 4px gaps; hover fades to muted grey. GitHub carries a small filled mark. No underline, no pill, no active state. Footer links are 13px muted, hover to ink.

### Stage Frame (signature)
The one loud element. A 16:10 window with a 1px hairline border and 16px corners on black, holding the live WebGL canvas. Below it, a centered caption (design name in ink at 16px/500, one-line blurb in muted 14px) reserves two lines of height so the layout never jumps when switching designs. Pressing fullscreen turns it into the immersive player described in Layout.

### Install Dialog
- **Style:** 460px max wide, #0a0a0a surface, hairline border, 16px corners, 15px body at 1.55, 18px/500 heading, round 44px close button. Numbered steps with muted markers.
- **Command field:** black inset with hairline border and 12px corners, mono command that selects on click, and a pressed-grey Copy button that confirms in place for 2s.

## Do's and Don'ts

### Do:
- **Do** keep every page surface on true black (#000) and every border at 1px hairline grey.
- **Do** use the off-white filled pill for exactly one primary action per view; every other button is a ghost pill, chip or round icon button.
- **Do** keep type in the system sans at 20px or below for headings, with weight 500 as the only emphasis.
- **Do** give nav links, pills and dialog controls a 44px hit area (40px icon buttons and 36px chips on desktop; chips grow to 44px on touch), and every control the shared 2px ink focus ring.
- **Do** draw icons as 16px line SVGs at stroke 1.5 with round caps, colored by `currentColor`.
- **Do** let the shader canvas carry all color, light and motion; chrome transitions stay at 0.2s ease-out and disappear under reduced motion.

### Don't:
- **Don't** add hue, gradients or glow to page chrome (text, buttons, borders, backgrounds). The shader canvas is the only exemption.
- **Don't** use box shadows; separate with a hairline border or a one-step darker or lighter surface.
- **Don't** set a large hero headline or full-bleed glowing hero; the stage is framed inside the column flow.
- **Don't** add square or slightly rounded buttons; pressable things are full pills.
