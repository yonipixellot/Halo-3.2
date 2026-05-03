# Halo — Locked Decisions Log

Decisions that are FINAL and should not be revisited without explicit user direction.

**Sources:** halo-bc-v2-changelog.md, memory files, wireframe HTMLs, conversation history

---

## Architecture & Navigation

| # | Decision | Date | Source |
|---|----------|------|--------|
| D1 | **Fixed persona model** — no context switching. System identifies who you are at onboarding; persona is permanent. | Apr 14 | changelog v2 |
| D2 | **4-tab bottom nav** for player/parent: Feed · Drops · Playlists · Watch · My Profile (5 tabs total). Coach: Home · Roster · Review · Watch · Settings. | Apr 15 | conversation |
| D3 | **Per-tab back stacks** — each tab maintains its own navigation history (PUSH/POP). SET_TAB switches without destroying stacks. | Apr 2026 | prototype |
| D4 | **Escape-key layering** — closes in order: Story → Ceremony → Sheet → Pop. | Apr 2026 | prototype |

## Content Model

| # | Decision | Date | Source |
|---|----------|------|--------|
| D5 | **Playlists replace Claim/Pin** — system auto-detects your clips. User action is "Add to Playlist", not claim/pin. | Apr 14 | changelog v2 |
| D6 | **All clip thumbnails are 9:16 vertical** (portrait). This is basketball vertical video content. | Apr 14 | changelog v2 |
| D7 | **Team Moments are 16:9 horizontal** — video thumbnails that open a landscape RecapPlayer. No rich detail page. "Just a fucking video thumbnail." | Apr 15 | conversation |
| D8 | **Coach reviews player UGC only** — training/gym/road clips. Game footage is auto-approved. | Apr 2026 | memory |
| D9 | **Parents are NOT in the roster** — coach roster is players only. No parent-invite CTAs. | Apr 2026 | memory |

## Badge & Notification Governance

| # | Decision | Date | Source |
|---|----------|------|--------|
| D10 | **One loud badge (Drops count)** + two quiet dots (Me/Watch). Home always silent. | Apr 13 | badge-governance.md |
| D11 | **Quiet hours 22:00–07:00** — all pushes suppressed, including Ceremony. Queues to first morning launch. | Apr 13 | badge-governance.md |
| D12 | **Never badge for marketing** — promotions, tips, "discover X" never trigger badges. | Apr 13 | badge-governance.md |
| D13 | **3+ drops in 60 min = bundled push** — badge still counts individually. | Apr 13 | badge-governance.md |

## Drop Ceremony

| # | Decision | Date | Source |
|---|----------|------|--------|
| D14 | **5 stages: Anticipation → Trigger → Reveal → Clip → Actions.** Auto-advances with timed transitions. | Apr 14 | flow v2 |
| D15 | **Stage 5 actions: Add to Playlist · Share · React** (NOT claim/pin). | Apr 14 | changelog v2 |
| D16 | **Anticipation strip on Home** — persistent when drops incoming/processing. Tapping opens Ceremony directly. | Apr 14 | changelog v2 |

## Persona-Specific Behavior

| # | Decision | Date | Source |
|---|----------|------|--------|
| D17 | **Player Home:** Stories ring + Your Highlights (9:16) + Team Moments (16:9) + Anticipation strip + Next Game. | Apr 14 | flow v2 |
| D18 | **Parent Home:** Child's highlights (view-only, no story creation) + Game recap + Share to family CTA. | Apr 14 | flow v2 |
| D19 | **Coach:** Dashboard with stats, Roster (players only), Review queue (UGC only), Watch, Settings. | Apr 2026 | prototype + memory |
| D20 | **Create Clip CTA in LiveGameScreen is coach-only** — player/parent should NOT see it. | Apr 15 | audit report C4 |

## Prototype / Naming

| # | Decision | Date | Source |
|---|----------|------|--------|
| D21 | **Use "Tal Weiss" as default player name** — never use Yoni's real name in the prototype. | Apr 2026 | memory |
| D22 | **Tab labels:** Lists→Playlists, TV→Watch, Me→My Profile (player/parent). | Apr 15 | conversation |

---

## Superseded Decisions (for reference)

These were part of v1 and are NO LONGER VALID:

- ~~Context pill for switching personas~~ → replaced by fixed persona (D1)
- ~~Claim/Pin workflow~~ → replaced by Playlists (D5)
- ~~Horizontal clip thumbnails~~ → replaced by vertical 9:16 (D6)
- ~~Rich detail page for Team Moments~~ → replaced by simple video thumbnail → player (D7)
- ~~Anticipation only in Ceremony~~ → now also on Home strip (D16)
