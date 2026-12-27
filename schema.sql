-- AnakMakanApa tables. Run this once in Supabase's SQL Editor.

CREATE TABLE dapurada_recipes (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  age TEXT NOT NULL CHECK (age IN ('6-8 months', '9-11 months', '1-2 years')),
  chef TEXT,
  ingredients TEXT[] NOT NULL,
  instructions TEXT,
  video_url TEXT,
  calories REAL,
  protein REAL,
  iron REAL,
  times_cooked INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE dapurada_items (
  id SERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('have', 'to_buy'))
);

-- A Supabase safety setting: only our own server can use these tables
ALTER TABLE dapurada_recipes ENABLE ROW LEVEL SECURITY;
ALTER TABLE dapurada_items ENABLE ROW LEVEL SECURITY;
