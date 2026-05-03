# Halo — Stakeholder Persona Map

**Source:** halo-persona-vision.docx / .html (April 2026)

---

## Central Strategic Tension

Isaac + Roy want Halo to own the identity graph and engagement engine — a behavior-driven loop where every Drop, claim, and highlight feeds the system. Yuval + execution team are fighting to ship a stable baseline. Yoni is designing the visual language for a product whose architecture is still being defined. Ruslan won't build until spec is solid. Hanna won't let sprint start without locked requirements. **The gap between vision layer and delivery layer is Halo's defining challenge.**

---

## Isaac — VP Product Strategy

**Mental model:** Halo is a behavioral identity graph with a UI on top.

- Owns engagement engine and identity graph — partners get HALO Console with guardrails, never raw Braze/user access
- "Drop loop" = core engagement mechanic: Drop arrives → user reacts/shares/saves → graph enriches → better drops
- Two strategic layers: consumer platform (fans) + partner console (teams/leagues)
- Adsense integration on Drops (future)
- Frustrated that graph isn't being fed yet — UX is passive, not pull-based

## Roy Sgan-Cohen — CEO / CPO

**Mental model:** Halo must be customer-driven at GameChanger level or it fails.

- UI must make fans *want* to engage (update data, react, share) — not just consume
- Data entities as nodes: Game, Athlete, Fan, Team, Highlight — all interconnected
- Dark mode and adaptive themes as design system priority
- SDK calling graph services
- Frustrated by predefined journeys, static UX, design decisions without behavioral backing

## Yuval Dor — Product Manager

**Mental model:** Boots on the ground bridging vision and delivery.

- Dark theme as default, engagement through highlights
- Athlete claiming as competition mechanic
- US partners need full analytics transparency
- IBBA as proving ground
- Frustrated by scope creep — too many features half-done, partners expecting PowerBI-level analytics, Braze not live

## Yam Ben Zvi — Senior Product Manager

**Mental model:** The quality/detail layer.

- Design configuration per client, ad server integration
- Every feature needs clear definition of done
- Clips Hub as central place
- Frustrated by missing requirements, late bug discovery, team misunderstandings

## Hanna Bortnyk — QA / Project Manager

**Mental model:** Early warning system — team should plan ahead not react.

- Every sprint starts with locked requirements
- Clear onboarding documentation for self-serve
- QA framework covering full Advantage → CMS → OTT pipeline
- Frustrated by delayed requirements, insufficient documentation, ignored risk warnings

## Yoni Levy — Design Lead

**Mental model:** Building the visual language for a platform still finding its identity.

- Dark theme as default aesthetic
- Design system tokens per brand
- Every empty state designed
- Mobile-first UX strategy
- Frustrated by joining mid-project, unclear mobile scope, late graphic assets

## Ruslan Honchar — Engineering Lead

**Mental model:** Architecture guardian — slows down when spec is unclear (from experience, not resistance).

- Architecture alignment before implementation
- Advantage ↔ CMS sync automated and reliable
- All environments in sync
- Frustrated by features announced without architecture discussion, unclear E2E testing ownership

---

## Cross-Persona Alignment Themes

1. **Graph vs. Product** — Isaac/Roy building toward behavioral identity graph. Everyone else building a sports app. Design must make app behaviors act as graph enrichment without burdening users.

2. **Engagement Loop vs. Feature Checklist** — Roy wants dynamic loop (Drop → Claim → Story → Highlight → Drop). Yuval manages sprint board of individual features. Design must translate loop into shippable UX.

3. **Partner Empowerment vs. Platform Control** — Isaac insists Pixellot own engagement engine; partners get guardrails. Yuval's US partners want full analytics. HALO Console must balance both.
