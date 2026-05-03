# Halo — Business Canvas & User Flow (B+C v2)

**Sources:** halo-bc-flow-v2.mermaid, halo-bc-v2-changelog.md, halo-direction-flows.html

---

## v2 Changelog (April 14, 2026)

Four changes from v1 to v2:

### 1. Fixed Persona (no context switching)
**Before:** Context pill in top bar lets users switch Player/Parent/Fan.
**After:** System identifies who you are at onboarding — persona is FIXED. No switching.
**Why:** A parent doesn't need player tools. A fan doesn't have an inner circle. The "switch" model treated personas as filters on the same content — but they're fundamentally different experiences.

### 2. Playlists Replace Claim/Pin
**Before:** User must "Claim" a moment and "Pin" it to their locker.
**After:** System auto-detects clips you appear in. User action is "Add to Playlist."
**Why:** The system already knows which clips feature you. Forcing a "claim" step is unnecessary friction. The meaningful action is *organizing*.

### 3. Vertical Thumbnails Everywhere
**Before:** Clip thumbnails rendered as horizontal/landscape cards.
**After:** ALL clip/highlight thumbnails are 9:16 portrait.
**Why:** Content model is vertical basketball highlights (TikTok/Reels-style). Horizontal thumbnails contradict the product identity.
**Exception:** Team Moments (full game recaps) ARE 16:9 horizontal — they're traditional long-form game video.

### 4. Drop Anticipation on Home
**Before:** Anticipation only part of Ceremony Stage 1, triggered by push.
**After:** Home shows a persistent anticipation strip when drops are incoming/processing.
**Why:** Anticipation should start from the moment you open the app, not just when push arrives.

---

## Complete User Flow

### Entry
App Launch → Has session? → No → Onboarding (3 screens) → Persona resolved (FIXED)

### Onboarding
1. Who are you? (Player / Parent / Fan)
2. Link identity (Team code · Roster match · Child link)
3. Notifications (Drops · Live games · Inner circle)

### Persona-Specific Home
- **Player:** Anticipation strip + Stories ring (YOU first) + Your Highlights rail (9:16) + Team Moments rail (16:9) + Next Game card + Processing indicator
- **Parent:** Anticipation strip + Child's highlights (view-only, no stories creation) + Game recap + Share to family CTA
- **Fan:** Live Now hero + Trending highlights + Following rail

### Drops Tab
Vertical feed, 9:16 media. Filters: All · Mine · Team · Family.
Drop Card → Story Viewer or Add to Playlist sheet.

### Story Viewer (3 segments per story)
1. INTRO — title, caption, metadata (auto-advance 3s)
2. CLIP — full-bleed 9:16 playback, stat overlay (auto-advance on clip end)
3. ACTIONS — Add to Playlist · Share · React (manual advance)

### Drop Ceremony (overlay, any tab)
Push notification → Full-screen overlay darkens current tab:
1. Anticipation (jersey number + team color)
2. Trigger (graph notified, inner circle pinged)
3. Reveal (first frame + title + duration)
4. Clip (full playback, no chrome)
5. Actions (Add to Playlist · Share · React · Save for Later)

### Watch Tab
Live Now + Replays + Following. Live game player has play-by-play. Coach gets "Create Clip" CTA (sends to Drops).

### Me Tab (Locker)
Avatar + Name + Stats row (Points · Drops · Badges) + My Playlists grid (9:16 covers) + Badges earned. Playlist Detail = vertical 9:16 grid → tap opens Story Viewer.

### Share Flow
Pick recipients (Inner Circle) → Confirm + optional note → Sent (graph: shared_internal, recipient notified).

### Playlist Flow
Pick existing playlist or Create new → Added toast → graph: playlist_added.

---

## Graph Events (silent)
Every React, Share, Playlist Add feeds the identity graph. This is the behavioral loop Isaac/Roy want: user actions → graph enrichment → better content delivery → more engagement.
