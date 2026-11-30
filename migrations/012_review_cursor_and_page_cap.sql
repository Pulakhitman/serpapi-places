-- Remember where review pagination stopped so a later visit can continue
-- instead of refetching the first page. Also let saved page limits match the
-- settings form (1–20); the previous check stopped at 10 while runs ignored
-- anything above 6.
ALTER TABLE source_place_records
  ADD COLUMN IF NOT EXISTS review_page integer,
  ADD COLUMN IF NOT EXISTS review_next_token text;

ALTER TABLE app_settings DROP CONSTRAINT IF EXISTS app_settings_serpapi_max_pages_check;
ALTER TABLE app_settings
  ADD CONSTRAINT app_settings_serpapi_max_pages_check
  CHECK (serpapi_max_pages BETWEEN 1 AND 20);
