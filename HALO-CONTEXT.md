# Halo — Project Context

> Last updated: April 27, 2026
> Status: Interactive prototype (React JSX, single-file)
> Files: `halo-app-v2.jsx` (source), `halo-preview-v2.html` (built preview)

---

## What is Halo?

Halo is Pixellot's new OTT product — a mobile-first app that auto-captures basketball highlights and delivers them to players, parents, and coaches. Think "Instagram meets ESPN" for youth basketball: the system records the game, auto-clips your best plays, and surfaces them in a vertical-video feed experience.

The key insight: **the content creates itself.** Pixellot cameras capture everything. AI clips the highlights. The app's job is surfacing the right content to the right person at the right time.

---

## Personas

Halo has three personas. **The system identifies who you are** — there's no manual switching. Each persona gets a completely different experience.

**Player** — The primary user. Sees their own auto-captured highlights, game stats, badges, and team moments. Can organize moments into playlists and share with teammates. The feed is built around the player's game-day lifecycle.

**Parent / Fan** — Sees their kid's (or followed player's) highlights. Cannot create content or manage highlights. Experiences the app as a consumer — "show me my kid's best plays." Doesn't see stories or create content.

**Coach** — Manages the team roster (players only, never parents). Reviews player-uploaded content (training, gym, road trip clips). Does NOT review auto-captured game footage — that flows automatically. Has a dashboard with team stats and activity.

---

## Naming Conventions

These names are final and should be used in all UI copy:

| Internal / Old | User-Facing |
|---|---|
| clip | **moment** |
| story | **highlight** |
| story viewer | **highlight viewer** |
| team recap | **team moment** |

"Moment" = a single auto-captured video clip (9:16 vertical).
"Highlight" = a reel/compilation viewed in the vertical story-like viewer.
"Team moment" = a game recap or highlight reel (16:9 horizontal).

---

## Content Model

Everything in Halo is a **Drop** — the atomic content unit. A drop is a thumbnail that lives everywhere (feed, player page, team page, watch tab) and opens a vertical highlight viewer when tapped.

### Content Types

| Type | Description | Source |
|---|---|---|
| Player highlights | Auto-captured plays featuring you | System (Pixellot AI) |
| Condensed game | Shortened version of the full game | System |
| Clipping | Manual clip from the game | System / User |
| Player storytelling | Curated moments + contextual narrative text ("your best 3-pointer this season") | System-generated |
| Game recap | Short text summary of the game | System-generated |
| Play-by-play | Data breakdown from the game with seekable video | System (post-game) |
| Team moments | Full game recaps / highlight reels | System (16:9 horizontal) |

### Video Format Rules

- **Player moments** — always 9:16 vertical thumbnails. Tapping opens the vertical highlight viewer.
- **Team moments** — always 16:9 horizontal thumbnails. Tapping opens a landscape video player. No rich detail page around them — the recap IS the content.

---

## Feed Architecture — Direction B (Contextual Feed)

The feed auto-detects what mode to show based on game state. There are 4 modes:

### Pre-Game
Triggers when there's an upcoming game within 24 hours. Shows: dramatic countdown hero, "last matchup" drama card with historical stats, "who's watching" social proof, highlight circles, activity ticker, and the Drops section.

### Live
Triggers when a player's game is live. Shows: highlight circles (3 types — see below), score hero (white card, brutalist shadow, single WATCH LIVE CTA), Also Live horizontal cards (tap goes to Watch tab), activity ticker with flip animation, drop status indicator, and the Drops section.

### Post-Game
Triggers when the most recent game ended within 48 hours. Shows: result hero with W/L and score (dark), stat line card (PTS/AST/REB/MIN + shooting splits + rating), Drops section, share CTA, team recaps rail, activity ticker.

### Rest Day
Default fallback when no game is active. Shows: Drops section (with full time-based cascade), unclaimed badges, teammate highlights (story circles), activity ticker, team moments, game archive.

---

## The Drops Section — Smart Time-Based Cascade

The Drops section is shared across all 4 feed modes and decides what to show based on time:

1. **Recent content exists** (moments from last 2 days) → horizontal rail of 9:16 vertical thumbnails labeled "RECENT DROPS"
2. **No recent content, but recent ended games** (within 2 days) → "CONTENT INCOMING" card with score + "Moments dropping soon"
3. **No content, no recent games, but upcoming games within 2 days** → "COMING UP" list with countdown
4. **No games in 2 days, but games within 1 week** → "THIS WEEK" list
5. **Nothing at all** → "No games for your teams in the next 7 days"

---

## Highlight Circles (Story Circles)

Three content-type circles at the top of the feed (not per-person):

| Circle | Label | Content | Viewer |
|---|---|---|---|
| ⚡ | MY HL | Your personal auto-highlights | Vertical highlight viewer |
| 👥 | TEAM HL | Team recaps and compilations | Landscape video player |
| 🏀 | GAME HL | Highlights from specific games | Vertical highlight viewer |

The player's team affiliation must be visually clear without needing a dedicated "team stories" circle.

---

## Design Decisions — Locked In

These decisions were made during prototyping and should not be revisited without discussion:

1. **No context switching** — The system knows your persona. No picker, no toggle.
2. **No claim/pin per highlight** — The system auto-detects your clips. Users organize into playlists, not pin individually.
3. **Vertical thumbnails for moments** — All individual moment thumbnails are 9:16. Team moments are 16:9.
4. **Coach reviews UGC only** — Game footage is auto-approved. Coach queue is for player-uploaded content (training, gym, road trips).
5. **Parents not in roster** — Coach roster is players only. Parent linking happens via parent-side onboarding.
6. **Team moments = simple thumbnails** — Tap opens landscape player. No rich detail page wrapping them.
7. **Placeholder name: "Tal Weiss"** — Used as the default player name throughout the prototype.
8. **Light visual theme** — Feed cards use white/gray backgrounds, not dark. Brutalist design system: mono fonts, black borders, bold tracking, box shadows.

---

## Roadmap — Prototype Phases

### Phase 1 — Smart Drops Section ✅
Shared `DropsSection` component across all feed modes with time-based cascade logic.

### Phase 2 — Post-Game "Pack Reveal" (Next)
Two new components: an inline "waiting for content" card on the feed (shows score, builds anticipation like FIFA/NBA NFT pack opening), and a full-screen ceremony animation triggered on tap.

### Phase 3 — Game Page Post-Game Redesign
After a game ends, the game detail page becomes a content hub: score banner, player stats, highlight moments (as drop thumbnails), game recap text, and play-by-play timeline with seekable video.

### Phase 4 — Player Storytelling Cards
System-generated narrative drops — "Your best 3-pointer this season", "3 games in a row with 5+ assists" — with curated moments + contextual text. Surface on feed and player page.

### Phase 5 — Story Circles Refinement
Polish the 3 highlight circles, add team badge/name for affiliation clarity, connect to the finalized content types.

---

## Technical Setup

The prototype is a single React JSX file (`halo-app-v2.jsx`, ~4000 lines) that compiles into a standalone HTML preview.

**Build chain:**
1. `halo-app-v2.jsx` → esbuild (with `--jsx=automatic`) → `bundle-v2.js`
2. `build-html-v2.js` wraps the bundle into `halo-preview-v2.html` with Tailwind CDN
3. Open `halo-preview-v2.html` in any browser — no server needed

**Architecture:**
- `useReducer` for all state management (single state tree + action dispatcher)
- Seed data at the top of the file (games, drops, badges, recaps, notifications, roster)
- Sidebar panel for switching personas, feed modes, and triggering test scenarios
- Phone shell wrapper (393×852px, border-radius 44) simulating a mobile viewport

**To modify the prototype:**
1. Edit `halo-app-v2.jsx`
2. Run: `npx esbuild entry-v2.jsx --bundle --minify --format=iife --jsx=automatic --outfile=bundle-v2.js`
3. Run: `node build-html-v2.js`
4. Open `halo-preview-v2.html`

**Key code sections:**
- Lines 1-170: Seed data (people, drops, games, recaps, badges, notifications)
- Lines 170-380: State, reducer, helpers
- Lines 380-480: Shared primitive components (Label, Caption, Rail, etc.)
- Lines 480-700: Sidebar + PhoneShell + app root
- Lines 700-850: Onboarding flow
- Lines 850-920: FeedScreen (router for 4 modes)
- Lines 920-1160: PreGameFeed + LiveGameFeed
- Lines 1160-1400: PostGameFeed + RestDayFeed
- Lines 1400-1600: LiveDropCard, Rail, VerticalCard, HorizontalThumbCard
- Lines 1600+: Pushed screens, sheets, overlays, story viewer

---

## Team Feedback Summary (April 2026)

From the first stakeholder review by Itzik, Yuval, and Yam:

**Itzik:** Connect notification "allow" screen to player selection in onboarding. Strengthen drama/buildup inside game story. Feed needs timeline with highlights and stories. Layout isn't finalized — handle no-games / no-upcoming-drama states.

**Yuval:** Support A/B testing. Live game needs stronger feed presence. Watch page needs search. Focus NOW on player pre-game → post-game experience. Drops, playlist, and live-game pages need more focus.

**Yam:** Handle empty/sparse data states. Easy access to old/historical games. Defined the content model (drops as universal primitive, time-based feed logic, post-game pack reveal, play-by-play feature, system-generated storytelling).

**Consensus:** Feed elements are solid, structure needs rethinking. Priority is the player game-day lifecycle (pre → during → post). The feed should organize around the game as anchor.
