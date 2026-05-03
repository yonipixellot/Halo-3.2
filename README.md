# Halo · v3.2 (Liquid Glass)

A new approach to Pixellot's OTT2 sports streaming product. Single-file HTML prototype built with React (CDN), Tailwind (CDN), and a custom Apple Liquid Glass design language. Light + dark theme aware.

> **Live preview:** https://yonipixellot.github.io/halo-preview/
> **Previous version:** [Halo-3.1](https://github.com/yonipixellot/Halo-3.1)

---

## Run it

Open `halo-v3.2-glass.html` (or `index.html`, which is a build mirror) in any modern browser. No build step, no install — everything is loaded from CDN.

```bash
open halo-v3.2-glass.html
# or just double-click it in Finder
```

The dev sidebar on the left of the screen lets you jump between auth, onboarding, claim flow, all four tabs, and inject demo states.

---

## What's in the box

| File | What it is |
|---|---|
| `halo-v3.2-glass.html` | The prototype — single source of truth |
| `index.html` | Mirror of `halo-v3.2-glass.html` for the GitHub Pages deploy |
| `identity-circle-spec.html` | Standalone visual spec for the IdentityCircle component (4 kinds × LIVE) |
| `deploy.sh` | Pushes `index.html` to the `halo-preview` repo for the Pages deploy |
| `HALO-CONTEXT.md` | Full project context — feed architecture, design decisions, roadmap |
| `context/` | Personas, content model, business canvas, decisions log, terminology, visual direction, badge governance |

---

## Stack

- **React 18** via cdnjs (no build, no JSX — using `React.createElement` style)
- **Tailwind CSS** via CDN
- **Custom Liquid Glass tokens** — `--glass-card-bg`, `--glass-strong-bg`, `--menu-surface`, `--state-live`, etc., with a full `[data-theme="light"]` override layer
- **Single-file HTML** — everything lives in one file for fast iteration. Splitting comes later.

---

## Design language

**Apple Liquid Glass** (iOS 26 / WWDC 2025) adapted for Pixellot's cyan brand:

- Translucent surfaces with `backdrop-filter: blur(36px) saturate(180%)`
- `lg-glass`, `lg-glass-strong`, `lg-glass-card`, `lg-aura`, `lg-shine`, `lg-live-ember` building blocks
- Atmospheric backdrops (`lg-atmosphere`) on cinematic screens
- Theme-aware via CSS custom properties — every color cascades through the token system
- Live game card has a per-theme treatment: red is *signal* in light mode (clean glass + LIVE pill halo + ambient breath), red is *mood* in dark mode (full ember + tally light + broadcast sweep)

---

## Deploy

```bash
./deploy.sh
```

Copies `index.html` to the local clone of [`halo-preview`](https://github.com/yonipixellot/halo-preview), commits, and pushes. GitHub Pages serves from there.

> Note: must be run from a Mac (or any machine with network access to GitHub). The Cowork sandbox blocks `api.github.com` so the push step won't run inside Cowork sessions.

---

## What's new in v3.2

Headline changes from v3.1:

- **Full Liquid Glass rewrite** — every surface (Home, Watch, Profile, Auth, Onboarding, SideMenu, ClaimPage) speaks the new visual language
- **Light + dark theme system** — hoisted `data-theme` attribute, complete token cascade, opacity scale rebalanced for both modes
- **Deep-link claim flow** — coach shares a link → ClaimPage roster grid → instant auto-claim with coach revoke (per Yam's SAAS-3956 spec, simplified per product decision)
- **IdentityCircle component** — unified avatar circle for the Following bar (4 kinds × LIVE state), with its own visual spec doc
- **Per-theme live card** — different design philosophy per mode (signal vs mood)
- **Onboarding-aware claim** — mid-onboarding claims continue inside onboarding via a celebration step instead of snapping to home
- **SideMenu rewrite** — glass surface with brand presence, per-persona identity, icon-led rows, Coach Mode entry, real destructive Sign Out

---

## License

Internal Pixellot prototype. Not for redistribution.
