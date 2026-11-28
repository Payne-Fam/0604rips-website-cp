import { DatabaseSync } from 'node:sqlite';
import { resolve } from 'node:path';

const database = resolve(process.cwd(), 'data/cards.db');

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
