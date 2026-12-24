DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;

CREATE TABLE authors (
  id        SERIAL PRIMARY KEY,
  name      VARCHAR(100) NOT NULL UNIQUE,
  country   VARCHAR(500),
  born_year INTEGER CHECK (born_year IS NULL OR (born_year >= 1000 AND born_year <= 2100))
);

CREATE TABLE books (
  id         SERIAL PRIMARY KEY,
  title      VARCHAR(200) NOT NULL,
  author_id  INTEGER NOT NULL REFERENCES authors(id) ON DELETE RESTRICT,
  year       INTEGER CHECK (year IS NULL OR (year >= 1000 AND year <= 2100)),
  price      NUMERIC(8,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
  in_stock   BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);