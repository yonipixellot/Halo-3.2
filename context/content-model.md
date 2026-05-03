# Halo — Content Model & Information Architecture

**Sources:** halo-bc-flow-v2.mermaid, halo-bc-v2-changelog.md, memory files

---

## Core Content Units

### Drop
The atomic unit of Halo. A Drop is any piece of content delivered to a user — clips, badges, stats, coach messages. Drops arrive via the Drop Ceremony (push notification → 5-stage overlay). All drops land in the Drops tab feed.

### Clip (Highlight)
A vertical (9:16) auto-detected basketball highlight. The pipeline processes game footage and generates clips featuring specific players. System auto-detects who appears — no manual "claiming" needed. Clips are the primary content type.

### Team Moment / Recap
Horizontal (16:9) full-game content: full recaps, top plays, Q4 comebacks, defensive reels. These are traditional long-form game video, not auto-clipped verticals. Displayed as landscape thumbnails → open in landscape RecapPlayer.

### Badge
Achievement/milestone markers: three tiers (see badge-governance.md). Earned through engagement (streaks, reactions, shares). Displayed on Me tab.

### Story
Ephemeral highlight presentation. Stories ring on Home shows teammate/coach highlights. 9:16 fullscreen viewer with progress bars, tap zones, hold-to-pause. Player creates stories; Parent views only (no creation); Fan views followed teams.

### Playlist
User-created collections of clips. Replaces the old Claim/Pin model. Users organize highlights into playlists ("My Best Plays", "Season 2026", "For College Scouts"). Accessible from Me tab and via "Add to Playlist" action throughout the app.

---

## Personas & Content Scoping

Persona is FIXED at onboarding — no mid-session switching.

| Surface | Player | Parent | Coach |
|---------|--------|--------|-------|
| Home | Stories ring + Your Highlights + Anticipation strip + Next Game | Child's highlights (view-only) + Game schedule + Share to family | Dashboard (clips to review, players, active) |
| Stories | Creates & views | Views child's only — no creation | N/A |
| Drops | All types (clips, badges, stats) | Child's clips + coach messages | Review queue (player UGC only) |
| Me | Playlists + Badges + Identity stats | Saved clips of child + Family sharing | Settings |
| Ceremony | Full 5-stage | Simplified: Reveal → Clip → Share | N/A |
| Watch | Live games + Replays + Create Clip (coach only) | Live games + Replays | Live games + Replays |

---

## Navigation Structure

### Player / Parent — 5 tabs
FEED · DROPS · PLAYLISTS · WATCH · MY PROFILE

### Coach — 5 tabs
HOME (dashboard) · ROSTER · REVIEW · WATCH · SETTINGS

### Per-tab back stacks
Each tab maintains its own navigation stack (PUSH/POP). SET_TAB switches tabs without destroying stacks.

---

## Drop Ceremony — 5 Stages

1. **Anticipation** — Jersey number + team color, "Something just happened"
2. **Trigger** — Graph notified, inner circle pinged, "You're tagged"
3. **Reveal** — First frame + title + duration, vertical 9:16 preview
4. **Clip** — Full playback, stat overlay, no chrome
5. **Actions** — Add to Playlist · Share · React (NOT claim/pin)

Auto-advances: Trigger 2.5s → Reveal 2.5s → Clip (full duration) → Actions (manual).

---

## Anticipation Strip (Home)

Persistent strip on Player + Parent Home when drops are incoming:
- During live game: "Your drop arrives ~18:45" with pulsing countdown
- Post-game processing: "Processing 2 new clips..." with progress indicator
- No active game: hidden
- Tapping strip opens Ceremony directly when drop is ready

---

## Share Flow

Inner Circle first (Mom, Coach, teammates), external secondary (IG, TT, WA). Share creates a graph edge (shared_internal event). Recipients get notification.

---

## Badge Governance (summary)

- **Drops tab**: count badge (Tier 1) — only tab with a number
- **Me tab**: dot badge (Tier 2) — identity events only
- **Watch tab**: dot badge (Tier 2) — only when followed team is live
- **Home/Feed**: always silent (Tier 3)
- Full rules in badge-governance.md
