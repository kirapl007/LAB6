-- B3
SELECT b.* FROM books b
LEFT JOIN authors a ON b.author_id = a.id
WHERE a.id IS NULL;

-- C1
SELECT * FROM books
ORDER BY price DESC, title ASC;

-- C2
SELECT title
FROM books
WHERE year BETWEEN 1850 AND 1900
  AND title ILIKE '%o%';

-- C3
SELECT
  count(*)   AS total_books,
  sum(price) AS total_price,
  avg(price) AS avg_price,
  min(year)  AS earliest_year,
  max(year)  AS latest_year
FROM books;

-- C4
SELECT
  a.id,
  a.name,
  count(b.id)  AS book_count,
  avg(b.price) AS avg_price
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
GROUP BY a.id, a.name
ORDER BY book_count DESC;

-- C5
SELECT
  a.id,
  a.name,
  count(b.id) AS book_count
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
GROUP BY a.id, a.name
HAVING count(b.id) >= 3
ORDER BY book_count DESC;

-- C6 внешний ключ уже в schema.sql

-- C7 ошибка FK при вставке
INSERT INTO books (title, author_id) VALUES ('Test FK', 999);

-- C8 ошибка FK при удалении
DELETE FROM authors WHERE id = 1;

-- C9
SELECT b.title, a.name AS author_name, a.country
FROM books b
INNER JOIN authors a ON a.id = b.author_id
ORDER BY a.name;

-- C10
SELECT a.name, count(b.id) AS book_count
FROM authors a
LEFT JOIN books b ON b.author_id = a.id
GROUP BY a.id, a.name
ORDER BY a.name;

-- C11
CREATE INDEX IF NOT EXISTS idx_books_author_id ON books(author_id);
CREATE INDEX IF NOT EXISTS idx_books_year ON books(year);

EXPLAIN SELECT * FROM books WHERE author_id = 2;