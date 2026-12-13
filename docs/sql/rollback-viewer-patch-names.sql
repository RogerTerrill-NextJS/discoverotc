-- Optional undo of rename-viewer-patches.sql.
-- Restores matching display names; updated_at is refreshed by the existing trigger.
-- Use before making further edits to these names.
BEGIN;

WITH renames(current_name, previous_name) AS (
VALUES
  ('Edwards Air Force Base — Flight Test Heritage', 'EdwardsAFBEdwards Air Force Base — Flight Test Heritage'),
  ('Electronic Security Command', 'ElectronicSecurityCommand'),
  ('Lockheed Martin F-22 Raptor', 'F22DemoTeam'),
  ('Fox 3 — Jet Warbirds USA', 'F3'),
  ('Marine Adversaries — F-5N Tiger II', 'F5NTigerII'),
  ('Flying Leatherneck Aviation Museum — Marine Aviators for 113 Years', 'FLAMCoinFront'),
  ('MCAS Miramar 2024 — Wings Over Miramar Flight Line 5K', 'KNKX5KFront'),
  ('Marine Aviation Logistics Squadron 13 — Ordnance', 'MALS13'),
  ('HSL-44 Detachment 5 — USS Briscoe, 1994', 'HSL-44 Det 5 MEF-294'),
  ('HSL-44 — SH-60B Seahawk Plane Captain', 'HSL-44_plane_captain'),
  ('Naval Mobile Construction Battalion 14 — Operation Iraqi Freedom II', 'Naval Mobile Construction Battalion 14'),
  ('San Diego Police Department', 'San Diego PD'),
  ('Mojave Air & Space Port at Rutan Field — Permission Granted', 'Mojave'),
  ('NASA — Meatball Insignia', 'NASA'),
  ('Rutledge Airborne — AT-802 SEAT Driver', 'Rutledge'),
  ('Rutledge Airborne — Air Tanker Flight Lead', 'RutledgeAirborne'),
  ('Rutledge Airborne — AT-802 SEAT Driver Challenge Coin', 'Rutledge Challenge Coin'),
  ('AC-130 Spectre Gunship', 'Spectre'),
  ('VMX-1 — Marine Operational Test and Evaluation Squadron One', 'VMX-1')
)
UPDATE public.viewer_patches AS p
SET name = r.previous_name
FROM renames AS r
WHERE p.name = r.current_name
RETURNING p.id, p.slug, r.current_name, p.name AS restored_name;

COMMIT;
