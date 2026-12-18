-- Dec 2026 Honda Marine NZ website update migration (review before applying to production Neon)
ALTER TABLE public.honda_models
  ADD COLUMN IF NOT EXISTS alternator text NOT NULL DEFAULT '';

-- Remove BF25 (not available in NZ)
DELETE FROM public.honda_models WHERE sku = 'bf25';

-- Rename iST models to Drive By Wire (NZ naming)
UPDATE public.honda_models
SET name = 'Honda BF200 Drive By Wire',
    model_code = 'BF200DK2XD0',
    drive_by_wire = true
WHERE sku = 'bf200ist';

UPDATE public.honda_models
SET name = 'Honda BF225 Drive By Wire',
    model_code = 'BF225DK2XD0',
    drive_by_wire = true
WHERE sku = 'bf225ist';

-- Ensure mechanical BF200 / BF225 / BF250 rows are marked mechanical (drive_by_wire = false)
UPDATE public.honda_models SET drive_by_wire = false, model_code = 'BF200DK2XR0' WHERE sku = 'bf200';
UPDATE public.honda_models SET drive_by_wire = false, model_code = 'BF225DK2XR0' WHERE sku = 'bf225';
UPDATE public.honda_models SET drive_by_wire = false, model_code = 'BF250DK2XR0' WHERE sku = 'bf250';

-- Add BF250 Drive By Wire (price left NULL / Enquire until DBW engine-only RRP confirmed)
INSERT INTO public.honda_models (
  sku, name, category, hp, sort_order, price, show_price,
  model_code, shaft, displacement, dry_weight, alternator, amp_charge,
  electric_start, trim_tilt, remote, vtec, drive_by_wire
) VALUES (
  'bf250dbw', 'Honda BF250 Drive By Wire', 'highpower', 250, 245, NULL, false,
  'BF250DK2XD0', '25" X-Long / 30" U-Long', 'V6 · 3583cc', '286kg (X) / 291kg (U)', '90 Amp', '60 Amp',
  true, true, true, true, true
)
ON CONFLICT (sku) DO UPDATE SET
  name = EXCLUDED.name,
  alternator = EXCLUDED.alternator,
  amp_charge = EXCLUDED.amp_charge,
  dry_weight = EXCLUDED.dry_weight,
  drive_by_wire = EXCLUDED.drive_by_wire;

-- Update confirmed outdated base RRP pricing (per hondamarine.co.nz Dec 2026)
-- BF2.3: $1,795 -> $1,395 (not on promo; base RRP reduced)
UPDATE public.honda_models SET price = 1395, dry_weight = '12.2kg' WHERE sku = 'bf23';
-- BF15 entry-level manual short-shaft BF15DK2SHD RRP is $5,495 (was $5,945 for electric-start BF15DK2SHSD)
UPDATE public.honda_models SET price = 5495, model_code = 'BF15DK2SHD', dry_weight = '46.5kg', electric_start = false WHERE sku = 'bf15';

-- Update NZ Alternator Output & Battery Charging Capacity specs across the range (per hondamarine.co.nz)
UPDATE public.honda_models SET alternator = '12 Amp', amp_charge = '6 Amp', dry_weight = '42kg' WHERE sku IN ('bf8', 'bf10');
UPDATE public.honda_models SET alternator = '12 Amp', amp_charge = '6 Amp', dry_weight = '46.5kg' WHERE sku IN ('bf15', 'bf20');
UPDATE public.honda_models SET alternator = '',       amp_charge = '10 Amp', dry_weight = '72.5kg' WHERE sku = 'bf30';
UPDATE public.honda_models SET alternator = '22 Amp', amp_charge = '17 Amp', dry_weight = '100kg' WHERE sku = 'bf40';
UPDATE public.honda_models SET alternator = '22 Amp', amp_charge = '17 Amp', dry_weight = '98kg (20") / 102kg (25")' WHERE sku = 'bf50';
UPDATE public.honda_models SET alternator = '22 Amp', amp_charge = '17 Amp', dry_weight = '110kg' WHERE sku = 'bf60';
UPDATE public.honda_models SET alternator = '44 Amp', amp_charge = '35 Amp', dry_weight = '165kg' WHERE sku = 'bf75';
UPDATE public.honda_models SET alternator = '44 Amp', amp_charge = '35 Amp', dry_weight = '165kg (L) / 171kg (X)' WHERE sku = 'bf80';
UPDATE public.honda_models SET alternator = '44 Amp', amp_charge = '35 Amp', dry_weight = '163kg' WHERE sku = 'bf90';
UPDATE public.honda_models SET alternator = '44 Amp', amp_charge = '35 Amp', dry_weight = '166kg (L) / 172kg (X)' WHERE sku = 'bf100';
UPDATE public.honda_models SET alternator = '55 Amp', amp_charge = '40 Amp', dry_weight = '217kg' WHERE sku IN ('bf115', 'bf135', 'bf150');
UPDATE public.honda_models SET alternator = '90 Amp', amp_charge = '60 Amp', dry_weight = '285kg' WHERE sku IN ('bf200', 'bf200ist');
UPDATE public.honda_models SET alternator = '90 Amp', amp_charge = '60 Amp', dry_weight = '284kg (X) / 289kg (U)' WHERE sku IN ('bf225', 'bf250');
UPDATE public.honda_models SET alternator = '90 Amp', amp_charge = '60 Amp', dry_weight = '286kg (X) / 291kg (U)' WHERE sku IN ('bf225ist', 'bf250dbw');
UPDATE public.honda_models SET alternator = '70 Amp', amp_charge = '70 Amp', dry_weight = '357kg (with prop)' WHERE sku = 'bf350';
