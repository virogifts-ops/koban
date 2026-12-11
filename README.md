# Koban

Japan→US landed-cost arbitrage desk for Pokémon card resellers.

Koban tells you whether a cheap Japanese listing (Mercari Japan, Suruga-ya, Yahoo Auctions) actually makes money once you add the proxy fee, shipping, 15% US import duty, FX and marketplace fees, then tracks your positions through to sale.

## Run it

It's a single static file with no build step and no dependencies. Open `index.html` in any browser. All data stays in your browser's localStorage.

## Live site

Enable GitHub Pages: **Settings → Pages → Deploy from a branch → `main` / root**. The site appears at `https://virogifts-ops.github.io/koban/`.

## What's in it

- **Calculator**: net profit, ROI, landed cost, break-even US price, duty and fees
- **Tracker**: positions from Sourced → In transit → In hand → Listed → Sold, with realized P&L
- **Deal Feed**: sample table (stub until a backend exists)
- **Settings**: default FX, duty, platform fee, outbound shipping, proxy

Full product, math, monetization, roadmap and risk notes are in the "Build docs" panel at the bottom of the page.

## Rule for changes

The landed-cost math lives in one place: `compute()` in `index.html`. Every new surface (feed, bulk screen, API) should call it rather than reimplement the formula.

Not affiliated with Nintendo, Creatures, GAME FREAK, or The Pokémon Company.
