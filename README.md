# Cited

AI-visibility reports for any local business, by LLCreativity LLC.

- `site/` — static landing page (`index.html`) and report page (`r.html`), deployed on GitHub Pages.
- `supabase/functions/cited-api/` — the API (Supabase edge function on project `igussyvvpcrgriugnvlx`, schema `cited`).
  It asks Claude with live web search six customer questions (written once per business type and cached in `cited.categories`), records which firms get named, scores the target firm,
  sells the one-time $297 fix pack through Stripe Checkout (price in `cited.config.price_cents`), writes it, and re-checks at 45 days.
- `site/blog/` — guides (SEO articles) at `/blog/<slug>/`, plain static pages sharing `style.css`.
- Orders: `/confirm` handles buyers who return; the two-minute cron (`/internal/prospects`) also sweeps open Stripe sessions, so a closed tab still gets delivered.
- Outreach: insert `cited.prospects` rows with status `new`; the cron checks them and writes all five emails to `sequence`. CPA and tax firms are never contacted.
