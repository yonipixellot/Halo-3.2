# Halo — Visual Direction & Design References

**Sources:** dazn-ux-research.md, dazn-design.md, nba-topshot-design.md, visual-references.html

---

## Design Philosophy

Halo sits between two poles: DAZN's broadcast-grade sports OTT and NBA Top Shot's collectible/moment-art culture. The product must feel like a premium sports platform (dark, confident, stadium-grade) while treating each highlight as a collectible moment worth celebrating.

---

## Steal from DAZN

- **Four-pillar taxonomy** (Watch, Play, Buy, Connect) — adapt to Halo's simpler model
- **Key Moments as non-linear primitive** — let users jump to highlights without scrubbing
- **Drawer pattern** for contextual actions
- **Personalized-first Home** — not a generic landing, a tailored feed
- **One font family + two line-heights** — clean, scalable type system
- **Inset box-shadow for selection state** — subtle, elegant
- **Broadcast chip** (live indicator, duration badge) — compact info display
- **Surgical signature color** — one accent used sparingly (DAZN = electric yellow)
- **Tarmac + Chalk neutral scales** — dark/light neutral families, not just black/white

## Avoid from DAZN

- Sport-first taxonomy (Halo is team-first, not sport-first)
- Sportsbook/betting integration
- Stats-heavy density (youth sports parents don't want ESPN-level data walls)
- Cold-start quiz
- Trial wall

---

## Steal from NBA Top Shot

- **Two-track design system** — UI chrome track (utilitarian, Chakra-like) vs. moment-art track (editorial, varied, celebratory). Halo needs this split: app shell is clean; ceremony/reveal moments get expressive treatment.
- **Sharp-rectangle buttons with one exception** — primary CTA gets slight radius, everything else is sharp. Creates visual hierarchy.
- **0.2em tracked uppercase labels** — for chips, badges, stat labels
- **Sort vocabulary** from marketplace — emphasize engagement data over raw metadata
- **Delayed rarity glow** — reveal animation shows card first, THEN glow intensifies. Creates suspense. Apply to Drop Ceremony reveal.

## Avoid from NBA Top Shot

- Minimal-chrome philosophy at scale (too sparse for a daily-use app)
- Sofia Sans Extra Condensed as body type (too niche)
- Only 9 CSS tokens (Halo needs more design system rigor)

---

## Visual Reference Board (6 categories)

### REF 01 — NBA Top Shot (El Dorado)
Retro-futurist aesthetic. Dark backgrounds, electric blue geometry, blazing red-orange characters. Extra-bold condensed sans-serif, 3D extrusion, flat vector illustration, neon grid perspective, diamond/gem motifs.
**Palette:** #080810 void black, #1E22FF electric blue, #4049FF royal blue, #FF3B1F hot red, #C0392B deep red, #A8B0FF periwinkle

### REF 02 — NBA Top Shot Queue UX Critique
User psychology around legitimacy and fairness. Three design principles for first-time users. Motion and sound as trust tools. Randomizer animation, sound design (riff/build-up/celebration), social proof in queue.

### REF 03 — NBA Team Sites Design System (Object x Engine Digital)
**Key insight:** One system, 30 color palettes, 30 brand personalities. Semantic token architecture (primary, secondary, surface, on-surface, accent) mapped per team. This is the model for Halo's multi-team theming.
Also: roster page pattern (large player photo + team color BG), live score widget as state machine (Pregame/Live/Final).

### REF 04 — Dark Gradient Glow Aesthetic
Luminous radial gradients as form definition on pure black. Glow as form, not outline.
**Halo applications:** team color glow on player cards, drop moment = glow trigger, athlete silhouette as negative space, dark mode as design precondition.
**Palette:** #00FF80 acid green, #00B0A0 teal, #3B6AFF electric blue, #FFD000 volt yellow, #FF1A88 hot pink

### REF 05 — Dark Sports App UI (Premier League Concept)
Deep navy vs. pure black distinction. Live match tab pattern. Discover/Following toggle = Drop Loop metaphor. Profile as gamified stats.
**Palette:** #0B1628 primary BG, #162036 card BG, #4B7BF5 accent blue, #1DB954 live green, #EF4444 away/loss

### REF 06 — Drop Reveal: Stacked Card Fan
Motion design: Stack State (entry) → Fan Out (reveal) → Hold (read) → Collapse (snap back). Camera HUD overlay aesthetic (corner brackets, crosshairs, monospace). Content richness signal. Stack state as scroll unit.

---

## DAZN Design Tokens (reference)

**Colors:** Tarmac family (dark neutrals #141414→#3D3D3D), Chalk family (light #F5F5F5→#FFFFFF), Signature yellow #F7FF1A (7% of visible area max)
**Typography:** Oscine (custom sans), weights 400/700/800, sizes 12–72px
**Spacing:** 4-8-12-16-24-32-48-64px scale
**Radius:** 2–12px (broadcast chip = 2px)
**Motion:** 120–320ms durations
**Accessibility:** 15.1:1 contrast ratio, yellow focus ring, motion preferences respected

---

## Design Principles for Halo (synthesized)

1. **Dark mode is the default** — not a toggle, a design precondition
2. **One surgical accent color** — used sparingly for maximum impact
3. **Vertical video is the visual identity** — 9:16 thumbnails everywhere (except Team Moments 16:9)
4. **Two-track system** — clean utilitarian chrome for navigation; expressive celebratory treatment for ceremonies/reveals
5. **Team color as theming primitive** — semantic tokens per team, like NBA Team Sites
6. **Glow as form** — gradients and glows define shapes, not outlines
7. **Motion creates trust** — delayed reveals, staged animations, sound design for key moments
