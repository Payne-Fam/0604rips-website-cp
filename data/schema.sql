CREATE TABLE cards (
  id INTEGER PRIMARY KEY,
  title TEXT NOT NULL,
  category TEXT NOT NULL,
  detail TEXT NOT NULL,
  image TEXT NOT NULL,
  image_alt TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('available', 'upcoming')),
  ebay_url TEXT,
  badge TEXT NOT NULL,
  sort_order INTEGER NOT NULL DEFAULT 0
);

INSERT INTO cards (title, category, detail, image, image_alt, status, ebay_url, badge, sort_order) VALUES
  ('The Diamond Collection', 'BASEBALL', 'Vintage-inspired favorites', '/cards/baseball.svg', 'Illustrated sample baseball trading card', 'available', 'https://www.ebay.com/sch/i.html?_nkw=baseball+trading+cards', 'COLLECTOR FAVORITE', 1),
  ('Above the Rim', 'BASKETBALL', 'Court-side collectibles', '/cards/basketball.svg', 'Illustrated sample basketball trading card', 'available', 'https://www.ebay.com/sch/i.html?_nkw=basketball+trading+cards', 'ON THE RADAR', 2),
  ('Sunday Legends', 'FOOTBALL', 'A little gridiron greatness', '/cards/football.svg', 'Illustrated sample football trading card', 'available', 'https://www.ebay.com/sch/i.html?_nkw=football+trading+cards', 'GAME DAY PICK', 3),
  ('The Next Big Pull', 'MYSTERY DROP', 'Something special is on deck', '/cards/coming-soon.svg', 'Illustrated sample mystery trading card', 'upcoming', NULL, 'COMING SOON', 1),
  ('Fresh from the Pack', 'FUTURE FIND', 'More finds are on the way', '/cards/basketball.svg', 'Illustrated sample basketball trading card', 'upcoming', NULL, 'COMING SOON', 2);
