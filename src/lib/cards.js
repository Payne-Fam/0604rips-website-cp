import { DatabaseSync } from 'node:sqlite';

const database = new URL('../../data/cards.db', import.meta.url);

export function getCards(status) {
  const db = new DatabaseSync(database, { readOnly: true });

  try {
    return db.prepare(`
      SELECT id, title, category, detail, image, image_alt, ebay_url, badge
      FROM cards
      WHERE status = ?
      ORDER BY sort_order, id
    `).all(status);
  } finally {
    db.close();
  }
}
