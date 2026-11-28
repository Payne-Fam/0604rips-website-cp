# 0604 Rips

A starter Astro storefront for sharing trading card listings and upcoming finds. The site is built as static HTML from a shared SQLite catalog.

## Get started

Use Node.js 22.23.4 or newer, then run these commands from the project root:

```sh
npm install
npm run dev
```

Open the local address printed by Astro. Run `npm run build` to generate the site in `dist/`, and `npm run preview` to preview that build. Node's built-in SQLite module may display an experimental warning.

## Update the card catalog

`data/cards.db` is the SQLite database used by the site. Open it with a SQLite editor or the `sqlite3` command-line tool. Both available and upcoming cards live in the `cards` table, and `src/lib/cards.js` provides a reusable `getCards(status)` query for Astro pages and components.

The database contains **examples**, not real listings. Replace them before publishing. The example eBay links point to searches; use the full URL of each actual eBay listing instead. Card images can be placed in `public/cards/` and referenced as `/cards/your-image.jpg`, or referenced by an absolute image URL. Provide meaningful image alt text.

For example, using `sqlite3 data/cards.db`:

```sql
DELETE FROM cards;
INSERT INTO cards (title, category, detail, image, image_alt, status, ebay_url, badge, sort_order)
VALUES ('Example card', 'BASEBALL', 'Card details and condition',
        '/cards/example.jpg', 'Front of example baseball card',
        'available', 'https://www.ebay.com/itm/123456789', 'AVAILABLE', 1);
INSERT INTO cards (title, category, detail, image, image_alt, status, ebay_url, badge, sort_order)
VALUES ('Upcoming card', 'BASKETBALL', 'Coming soon',
        '/cards/upcoming.jpg', 'Front of upcoming basketball card',
        'upcoming', NULL, 'COMING SOON', 1);
```

Use `available` for cards on sale and `upcoming` for cards not yet listed; move a card between sections by updating its status and eBay URL. `sort_order` controls the order within each section. Only HTTP(S) listing links are displayed. Remove the sample notice in `src/pages/index.astro` once the example catalog has been replaced, and update the company copy there to reflect your business.

Changes to the database are included when the site is built; rebuild and redeploy after updating it. Commit the updated database and any local images so they are available to your deployment. `data/schema.sql` records the original schema and sample data for reference; editing it does not change the existing database.