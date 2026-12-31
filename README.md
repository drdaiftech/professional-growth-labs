# Professional Growth Labs

A private growth hub: profile, radar, support. Plain HTML, no build step.

- `index.html`: the whole site
- `supabase.js`: @supabase/supabase-js 2.121.0, unmodified
- `supabase/migrations/`: the database, with row-level security so each member reaches only their own rows

The key in `index.html` is Supabase's publishable key, which is meant to be public. Never add a secret key here.
