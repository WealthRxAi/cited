# Cited

AI-visibility reports for CPA firms, by LLCreativity LLC.

- `site/` — static landing page (`index.html`) and report page (`r.html`), deployed on Vercel.
- `supabase/functions/cited-api/` — the API (Supabase edge function on project `igussyvvpcrgriugnvlx`, schema `cited`).
  It asks Claude with live web search six prospect questions, records which firms get named, scores the target firm,
  sells the one-time $297 fix pack through Stripe Checkout (price in `cited.config.price_cents`), writes it, and re-checks at 45 days.
- `site/blog/` — guides (SEO articles) at `/blog/<slug>/`, plain static pages sharing `style.css`.
