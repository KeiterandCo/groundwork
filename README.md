# Groundwork

A lightweight session logger for builders who work with AI. You log notable build sessions as they happen, and the analysis layer surfaces the patterns you keep missing so you stop learning the same lessons twice.

## Project status

In active development, Phase 1 of 4 complete. The foundation works: auth, protected routes, the landing page, and the full database schema with row-level security. The dashboard, log form, analysis, and review views exist as stubs with a complete spec and phase-by-phase build plan in `docs/`. It's open source, so if the idea is useful to you, you're welcome to clone it, follow along, or build ahead of me.

## What's built

- Astro + Tailwind scaffold with a dark, builder-tool design system
- Email and password auth via Supabase, with signup, login, logout, and session persistence
- Middleware protecting `/dashboard`, `/log`, `/analysis`, and `/review`
- Postgres schema with row-level security so users only ever see their own entries
- Landing page and branded 404
- Stub pages for every later phase, each marked with the phase that builds it

## What's next

Phases 2 through 4: the dashboard, the log entry form, the full log view with filters, the analysis view, and the monthly review. All of it is specified in detail in `docs/groundwork-kickoff.md`.

## Stack

Astro, Tailwind CSS, Supabase (Auth + Postgres), Netlify.

## Getting started

1. Clone the repo and install dependencies:

   ```sh
   npm install
   ```

2. Create a free [Supabase](https://supabase.com) project. In the SQL editor, run everything in `supabase/schema.sql`.

3. Copy `.env.example` to `.env.local` and fill in your project URL and anon key from Supabase Project Settings > API.

4. Run it:

   ```sh
   npm run dev
   ```

   The site is at `http://localhost:4321`.

## Deploying

The repo is set up for Netlify with the Astro Netlify adapter. Connect the repo to a Netlify site, set `PUBLIC_SUPABASE_URL` and `PUBLIC_SUPABASE_ANON_KEY` in the site's environment variables, and deploys run from `netlify.toml`. Any host that runs the Astro server output works too, swap the adapter in `astro.config.mjs`.

## Known limitations

- The route middleware checks for the presence of the auth cookie, not its validity. Real data protection lives in Supabase row-level security, which is enforced regardless. Verify the JWT in `src/middleware.ts` before shipping anything sensitive behind those routes.
- Desktop first. Mobile layout was scoped out of v1.

## Docs

- `docs/groundwork-spec.md`: full product spec, data model, and definition of done
- `docs/groundwork-kickoff.md`: phase-by-phase build plan with detailed specs for every unbuilt view
- `docs/groundwork-decision-log.md`: why it's built the way it is
- `docs/phase-1-handoff.md`: state of the build at handoff

## License

MIT. Take it, use it, build on it.
