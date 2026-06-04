# Ascendos — AI Automation Agency

Marketing site for **Ascendos**, an AI lead-system agency for UK remodeling and home improvement businesses.

**Live site:** _Set after GitHub Pages activates_

## What's in this repo

| File | Purpose |
|---|---|
| `index.html` | The complete single-page site — all CSS, JS and images inlined. Drop-in deployable anywhere. |
| `logo.png` | Brand mark (blue mountain peaks). Also embedded as a base64 data URL inside `index.html`. |
| `matteo.png` | Founder photo used in the About page. Also inlined as base64 in `index.html`. |

## Pages

- **Home** — hero with workflow visualization, what we do, why choose Ascendos, how it works, AI demo, live workflow, FAQ
- **About Us** — founder story (Matteo), core values
- **Who We Serve** — interactive numbered showcase + "Also Serving" overflow
- **Book a Free Call** — 15-min strategy call booker, UK-only availability, slots from 12pm
- **Privacy Policy** + **Terms & Conditions**

## Stack

- Plain HTML, CSS and vanilla JS — zero build step
- **Fonts:** Manrope (UI) + DM Serif Display (headlines) + DM Sans (body), via Google Fonts
- **Imagery:** Unsplash hotlinks for project photos; logo & founder photo inlined as base64 data URLs
- **Hosting:** GitHub Pages

## Local development

Just open `index.html` in any browser — there's nothing to build or install.

> **Canonical source:** `ascendos-website/index.html` is the **only** copy of the site. Any earlier `ascendos_3.html` in `Downloads/` has been archived to `Downloads/_archive/` to prevent edits from going out of sync with GitHub.

## Deploying changes

The repo ships with a one-command publish helper that stages every change, commits with an auto-timestamp message, and pushes:

```bash
# macOS / Linux / Git Bash on Windows
./publish.sh                      # auto-message
./publish.sh "Hero copy tweak"    # custom message

# Windows cmd / PowerShell
publish.bat
publish.bat "Hero copy tweak"
```

GitHub Pages auto-rebuilds within ~60 seconds. If you prefer the long form:

```bash
git add index.html
git commit -m "Your change description"
git push
```

---

© 2026 Ascendos. All rights reserved.
