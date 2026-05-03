# Halo Context — Quick Reference Index

Read these docs before making prototype changes so you don't lose context across sessions.

---

## Documents

| File | What's in it | When to read |
|------|-------------|--------------|
| [personas.md](personas.md) | 7 stakeholders (Isaac, Roy, Yuval, Yam, Hanna, Yoni, Ruslan) — vision, frustrations, alignment tensions | Before making strategic/scope decisions |
| [content-model.md](content-model.md) | Drops, Clips, Recaps, Stories, Badges, Playlists. Persona scoping table. Navigation structure. Ceremony stages. Share/Playlist flows. | Before adding or changing any content type or screen |
| [badge-governance.md](badge-governance.md) | 3-tier badge system, push notification taxonomy, clearing rules, anti-patterns, governance process | Before touching badges, notifications, or tab indicators |
| [business-canvas.md](business-canvas.md) | B+C v2 changelog (4 key changes), complete user flow from entry through all screens | Before adding new flows or modifying existing navigation |
| [visual-direction.md](visual-direction.md) | DAZN steal/avoid, NBA Top Shot steal/avoid, 6 visual references with palettes, synthesized design principles | Before making visual/aesthetic decisions |
| [terminology.md](terminology.md) | Glossary of all Halo terms — product, content, UX, personas, technical, design references | When encountering unfamiliar terms |
| [decisions-log.md](decisions-log.md) | 22 locked decisions + superseded decisions list | Before proposing changes — check if it's already decided |

---

## Source Documents (in parent `/Halo/` folder)

These are the original unabridged sources. The context files above are condensed from these:

- `halo-persona-vision.docx` / `.html` — Full stakeholder persona document
- `halo-badge-governance.md` — Full badge governance rules
- `halo-bc-flow-v2.mermaid` — Complete Mermaid user flow diagram
- `halo-bc-v2-changelog.md` — v2 changelog with rationale
- `dazn-ux-research.md` — DAZN OTT research synthesis
- `dazn-design.md` — DAZN design system teardown
- `nba-topshot-design.md` — NBA Top Shot design study
- `visual-references.html` — 6 visual reference categories with images
- `halo-direction-flows.html` — Direction comparison (A/B/C/Hybrid)
- `halo-prototype.html` — Earlier interactive prototype (v1, some decisions superseded)
- `halo-wireframe-app.html` — Wireframe of final B+C flow
- `halo-wireframes-bc.html` — Comprehensive low-fi wireframe set

---

## How to Use

**Starting a new session?** Read `INDEX.md` → then `decisions-log.md` → then whichever topic file is relevant to the task.

**Making a prototype change?** Check `decisions-log.md` first to avoid undoing locked decisions.

**Adding a new feature?** Read `content-model.md` for how it fits the information architecture, then `personas.md` for which stakeholders care about it.
