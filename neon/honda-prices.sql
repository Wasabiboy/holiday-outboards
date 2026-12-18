-- Honda new-outboard pricing (admin-managed, public display)

CREATE TABLE IF NOT EXISTS public.honda_models (
  sku text PRIMARY KEY,
  name text NOT NULL,
  category text NOT NULL DEFAULT 'portable'
    CHECK (category IN ('portable', 'midrange', 'inline4', 'highpower', '300plus')),
  hp numeric(6,1),
  sort_order integer NOT NULL DEFAULT 0,
  price numeric(10,2),
  show_price boolean NOT NULL DEFAULT false,
  notes text NOT NULL DEFAULT '',
  model_code text NOT NULL DEFAULT '',
  shaft text NOT NULL DEFAULT '',
  displacement text NOT NULL DEFAULT '',
  prop text NOT NULL DEFAULT '',
  fuel_tank text NOT NULL DEFAULT '',
  dry_weight text NOT NULL DEFAULT '',
  alternator text NOT NULL DEFAULT '',
  amp_charge text NOT NULL DEFAULT '',
  manual_start boolean NOT NULL DEFAULT false,
  electric_start boolean NOT NULL DEFAULT false,
  power_tilt boolean NOT NULL DEFAULT false,
  trim_tilt boolean NOT NULL DEFAULT false,
  tiller boolean NOT NULL DEFAULT false,
  remote boolean NOT NULL DEFAULT false,
  vtec boolean NOT NULL DEFAULT false,
  drive_by_wire boolean NOT NULL DEFAULT false,
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS honda_models_sort_idx
  ON public.honda_models (sort_order, sku);

DROP TRIGGER IF EXISTS honda_models_updated_at ON public.honda_models;
CREATE TRIGGER honda_models_updated_at
  BEFORE UPDATE ON public.honda_models
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();

-- Spec / price columns for existing DBs (safe to re-run)
ALTER TABLE public.honda_models
  ADD COLUMN IF NOT EXISTS model_code text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS shaft text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS displacement text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS prop text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS fuel_tank text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS dry_weight text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS alternator text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS amp_charge text NOT NULL DEFAULT '',
  ADD COLUMN IF NOT EXISTS manual_start boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS electric_start boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS power_tilt boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS trim_tilt boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS tiller boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS remote boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS vtec boolean NOT NULL DEFAULT false,
  ADD COLUMN IF NOT EXISTS drive_by_wire boolean NOT NULL DEFAULT false;

-- Seed SKUs only (prices/specs applied by _seed_july2025.js or admin)
INSERT INTO public.honda_models (sku, name, category, hp, sort_order, price, show_price) VALUES
  ('bf23', 'Honda BF2.3', 'portable', 2.3, 10, NULL, false),
  ('bf5', 'Honda BF6', 'portable', 6, 20, NULL, false),
  ('bf8', 'Honda BF8', 'portable', 8, 30, NULL, false),
  ('bf10', 'Honda BF10', 'portable', 10, 40, NULL, false),
  ('bf15', 'Honda BF15', 'portable', 15, 50, NULL, false),
  ('bf20', 'Honda BF20', 'portable', 20, 60, NULL, false),
  ('bf30', 'Honda BF30', 'midrange', 30, 80, NULL, false),
  ('bf40', 'Honda BF40', 'midrange', 40, 90, NULL, false),
  ('bf50', 'Honda BF50', 'midrange', 50, 100, NULL, false),
  ('bf60', 'Honda BF60', 'midrange', 60, 110, NULL, false),
  ('bf75', 'Honda BF75', 'midrange', 75, 120, NULL, false),
  ('bf80', 'Honda BF80', 'midrange', 80, 130, NULL, false),
  ('bf90', 'Honda BF90', 'midrange', 90, 140, NULL, false),
  ('bf100', 'Honda BF100', 'midrange', 100, 150, NULL, false),
  ('bf115', 'Honda BF115', 'inline4', 115, 160, NULL, false),
  ('bf135', 'Honda BF135', 'inline4', 135, 170, NULL, false),
  ('bf150', 'Honda BF150', 'inline4', 150, 180, NULL, false),
  ('bf175', 'Honda BF175', 'highpower', 175, 190, NULL, false),
  ('bf200', 'Honda BF200', 'highpower', 200, 200, NULL, false),
  ('bf200ist', 'Honda BF200 Drive By Wire', 'highpower', 200, 210, NULL, false),
  ('bf225', 'Honda BF225', 'highpower', 225, 220, NULL, false),
  ('bf225ist', 'Honda BF225 Drive By Wire', 'highpower', 225, 230, NULL, false),
  ('bf250', 'Honda BF250', 'highpower', 250, 240, NULL, false),
  ('bf250dbw', 'Honda BF250 Drive By Wire', 'highpower', 250, 245, NULL, false),
  ('m300', 'Honda M300', '300plus', 300, 250, NULL, false),
  ('bf350', 'Honda BF350', '300plus', 350, 260, NULL, false)
ON CONFLICT (sku) DO UPDATE SET
  name = EXCLUDED.name,
  category = EXCLUDED.category,
  hp = EXCLUDED.hp,
  sort_order = EXCLUDED.sort_order;
