# Koban

Japan→US landed-cost arbitrage desk for Pokémon card resellers.

Koban tells you whether a cheap Japanese listing (Mercari Japan, Suruga-ya, Yahoo Auctions) actually makes money once you add the proxy fee, shipping, 15% US import duty, FX and marketplace fees, then tracks your positions through to sale.

## Run it

It's a single static file with no build step and no dependencies. Open `index.html` in any browser. All data stays in your browser's localStorage.

## Live site

Enable GitHub Pages: **Settings → Pages → Deploy from a branch → `main` / root**. The site appears at `https://virogifts-ops.github.io/koban/`.

## What's in it

Liquid Glass UI, built phone-first.

- **Calculator**: two steps (what you buy, what it sells for) with quick-fill chips, steppers, a paste-price button, a "price it for X% ROI" shortcut and a live FX rate. Net profit, ROI, landed cost, break-even price and a cost breakdown bar update as you type.
- **Positions**: Sourced → In transit → In hand → Listed → Sold, with realized P&L
- **Deals**: sample feed run through the same maths, with a Load button into the calculator (stub until a backend exists)
- **Settings**: default FX, duty, platform fee, outbound shipping, proxy

Full product, math, monetization, roadmap and risk notes are in the "Build docs" panel at the bottom of the page.

## Rule for changes

The landed-cost math lives in one place: `compute()` in `index.html`. Every new surface (feed, bulk screen, API) should call it rather than reimplement the formula.

Not affiliated with Nintendo, Creatures, GAME FREAK, or The Pokémon Company.

## Turn on accounts (cloud backup + sign-in)

Accounts are built in but switched off until you connect a free [Supabase](https://supabase.com) project. Until then Koban saves on the device only.

1. Create a Supabase project.
2. **SQL Editor**: paste and run `supabase/schema.sql`. This creates one private row per user, protected by row-level security.
3. **Authentication → Providers → Google**: create a Web OAuth client in Google Cloud Console, set its redirect URI to the callback URL Supabase shows, then paste the client ID and secret back into Supabase.
4. **Authentication → URL Configuration**: set the Site URL to your GitHub Pages address and add it under Redirect URLs.
5. **Project Settings → API**: copy the Project URL and the `anon` public key into the `CONFIG` line in `index.html` (`supabaseUrl`, `supabaseAnonKey`). The anon key is public by design. Never paste the `service_role` key anywhere in this repo.
6. Email sign-in links work with no extra setup. Sign in with Apple needs a paid Apple Developer membership. Once that is configured in Supabase, set `apple: true` in `CONFIG`.

How sync works: the app always runs from local storage and backs up to your account a moment after each change. On a new device it merges what is there with the cloud copy. If two devices edit at once, the last save wins.
