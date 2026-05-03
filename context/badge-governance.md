# Halo — Badge Governance

**Source:** halo-badge-governance.md (April 13, 2026)

---

## Core Principles

1. **One primary gravity source** — only Drops gets a live counter badge. Everything else silent by default.
2. **Three tiers**: count vs. dot vs. none — used deliberately.
3. **Every badge needs a clearing rule** — a badge that never clears loses meaning.
4. **Never badge for marketing** — promotions never trigger badges.
5. **Badge state is per-device, per-context** — switching persona re-scopes counts.

---

## Tier 1 — Count Badge (number)

**Allowed only on:** Drops tab.
**Trigger:** unread Drop relevant to current persona.
**Clears:** user enters Drops tab AND scrolls past the drop, or marks read, or opens via Ceremony deeplink.
**Max:** 99+ (never four digits).
**Visual:** filled circle, accent color, white numerals, 16px min.

## Tier 2 — Dot Badge (presence)

**Allowed on:** Me (occasionally), Watch (rarely).
- Me dot = identity event (first claim, streak milestone, new badge earned). Clears on tab entry.
- Watch dot = followed team is live *right now*. Clears when game ends or user opens Watch.
**Never triggers for:** new content, partner offers, settings, onboarding nudges.
**Visual:** 6px filled dot, accent color, no number.

## Tier 3 — No Badge (silent)

**Default for:** Home. Rationale: every load shows fresh content anyway.

---

## Push Notifications

| Event | Push? | Deeplink | Badge |
|---|---|---|---|
| Your Drop ready | Yes (high priority) | Ceremony | Drops count |
| Teammate's Drop | Yes (if follows) | Drops tab | Drops count |
| Followed player Drop | Opt-in | Drops tab | Drops count |
| Reaction to your Drop | Yes | Drop detail | Drops count |
| Team going live | Opt-in | Watch | Watch dot |
| Streak at risk | Opt-in | Me | Me dot |
| Claim confirmation | Silent in-app | — | None |
| Marketing/promo | Never | — | None |

**Quiet hours:** 22:00–07:00 local. All pushes suppressed (including Ceremony — queues to first morning launch).
**Bundling:** 3+ drops in 60 min → bundle into one push. Badge still counts each individually.

---

## In-App Inline Badges

**Allowed:** Stories ring pulse, profile card reaction dots, filter chip counts ("2 new").
**Forbidden:** badges on empty states, recommended content, commerce surfaces.

---

## State Machine (Drops badge)

```
idle(0) → new Drop → counting(n) → user enters tab → viewing → scrolls past → idle(0)
```

Edge cases: push deeplink decrements by 1; mark-all-as-read clears instantly (24h server-side undo); context switch recalculates; offline syncs on reconnect.

---

## Anti-Patterns

1. Red badge on every tab
2. Badges that grow past 99
3. "Did you know?" tip badges
4. Marketing pushes with badges
5. Silent badge that never clears
6. Badge on the active tab

**Governance:** New push type requires Yoni + Yuval co-sign. Quarterly review — Tier 2 badges firing < 10% of sessions for 3 months get removed. Target badge-to-tap ratio > 40%.
