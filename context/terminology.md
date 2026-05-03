# Halo — Terminology Glossary

---

## Product & Platform

| Term | Definition |
|------|-----------|
| **Halo** | Pixellot's OTT 2.0 consumer platform for youth/amateur sports. Codename for the next-gen experience replacing the current OTT app. |
| **OTT2** | Internal project name. OTT = Over-The-Top (streaming delivered over internet). OTT2 = second generation of Pixellot's consumer-facing platform. |
| **HALO Console** | Partner-facing configuration dashboard. Teams/leagues use it to manage their Halo presence. Partners get guardrails, never raw Braze/user access. |
| **Advantage** | Pixellot's existing backend platform (camera management, video processing). Advantage → CMS → OTT is the content pipeline. |
| **CMS** | Content Management System sitting between Advantage (processing) and OTT (consumer app). |
| **Braze** | Third-party engagement/marketing automation platform. Used for push notifications and user journeys. Not yet live on production. |
| **Identity Graph** | Behavioral data layer that connects users, clips, reactions, shares, and engagement patterns. Isaac's strategic vision — every user action enriches the graph. |
| **IBBA** | International Basketball Bundesliga Association — proving ground / early adopter for Halo features. |

## Content Units

| Term | Definition |
|------|-----------|
| **Drop** | The atomic content unit. Any piece of content delivered to a user: clips, badges, stats, coach messages. Arrives via Drop Ceremony. |
| **Clip / Highlight** | A vertical (9:16) auto-detected basketball highlight from game footage. System auto-detects which players appear. |
| **Team Moment / Recap** | Horizontal (16:9) full-game content: full recaps, top plays, Q4 comebacks, defensive reels. Traditional long-form game video. |
| **Story** | Ephemeral highlight presentation (Instagram Stories-like). 3 segments: Intro → Clip → Actions. Vertical 9:16 fullscreen. |
| **Badge** | Achievement/milestone marker. Three tiers. Earned through engagement (streaks, reactions, shares). |
| **Playlist** | User-created collection of clips. Replaces the old Claim/Pin model. "My Best Plays", "Season 2026", "For College Scouts", etc. |

## User Experience

| Term | Definition |
|------|-----------|
| **Drop Ceremony** | Full-screen 5-stage overlay when a new Drop arrives. Stages: Anticipation → Trigger → Reveal → Clip → Actions. The signature UX moment of Halo. |
| **Anticipation Strip** | Persistent Home strip showing when drops are incoming/processing. "Your drop arrives ~18:45" or "Processing 2 new clips..." |
| **Inner Circle** | A user's close sharing network (Mom, Coach, teammates). Primary share targets before external platforms (IG, TT, WA). |
| **Drop Loop** | The core engagement mechanic: Drop arrives → user reacts/shares/saves → graph enriches → better content delivery → more engagement. Isaac's strategic vision. |
| **Locker** | The Me tab concept — your personal space containing playlists, badges, identity stats. |

## Personas

| Term | Definition |
|------|-----------|
| **Player** | Primary persona. A youth athlete who receives highlights of themselves. Creates stories, earns badges, builds playlists. |
| **Parent** | Views child's highlights. Read-only stories (no creation). Shares to family. Does NOT appear in coach roster. |
| **Coach** | Reviews player UGC (training/gym/road clips only — game footage is auto-approved). Manages roster (players only, no parents). Has Create Clip tool during live games. |
| **Fan** | Follows teams/players. Views trending highlights. No inner circle, no ceremony. |

## Technical

| Term | Definition |
|------|-----------|
| **PhoneShell** | The 393×852px iPhone 14 Pro frame wrapping the prototype. Includes dynamic island, status bar. |
| **BackBar** | Sticky frosted navigation bar with back button. z-index 30, backdrop-filter blur. |
| **SheetHost** | Bottom-sheet overlay system. z-index 60/61. Handles share, playlist, create-playlist sheets. |
| **Pipeline** | Pixellot's video processing pipeline. Ingests game footage → processes → generates auto-detected clips → delivers as Drops. |
| **Seeded RNG** | Deterministic random number generator keyed to drop.id. Produces stable fake stats across re-renders. |

## Design References

| Term | Definition |
|------|-----------|
| **Tarmac** | DAZN's dark neutral color family (#141414 → #3D3D3D). Reference for Halo's dark palette. |
| **Chalk** | DAZN's light neutral family (#F5F5F5 → #FFFFFF). |
| **Oscine** | DAZN's custom-licensed sans-serif typeface. Reference only — Halo will have its own type system. |
| **Two-track system** | NBA Top Shot's approach: utilitarian UI chrome track + expressive moment-art track. Halo should adopt this split. |
