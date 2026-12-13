-- Standalone Supabase SQL Editor script. Not an automatic migration.
-- Updates names only; the existing updated_at trigger also runs.
-- Titles describe the pictured items; not every item has an official title.
-- F22DemoTeam shows a Lockheed Martin aircraft patch, not a confirmed demo-team patch.
-- Unconfirmed: Raiders, MillionAiress, RutledgeCoinBack are intentionally omitted.
-- Already descriptive names are omitted except the malformed Edwards entry.
-- Run only the preview section first to review matches without changing records.

WITH renames(old_name, new_name) AS (
VALUES
  ('EdwardsAFBEdwards Air Force Base — Flight Test Heritage', 'Edwards Air Force Base — Flight Test Heritage'),
  ('ElectronicSecurityCommand', 'Electronic Security Command'),
  ('F22DemoTeam', 'Lockheed Martin F-22 Raptor'),
  ('F3', 'Fox 3 — Jet Warbirds USA'),
  ('F5NTigerII', 'Marine Adversaries — F-5N Tiger II'),
  ('FLAMCoinFront', 'Flying Leatherneck Aviation Museum — Marine Aviators for 113 Years'),
  ('KNKX5KFront', 'MCAS Miramar 2024 — Wings Over Miramar Flight Line 5K'),
  ('MALS13', 'Marine Aviation Logistics Squadron 13 — Ordnance'),
  ('HSL-44 Det 5 MEF-294', 'HSL-44 Detachment 5 — USS Briscoe, 1994'),
  ('HSL-44_plane_captain', 'HSL-44 — SH-60B Seahawk Plane Captain'),
  ('Naval Mobile Construction Battalion 14', 'Naval Mobile Construction Battalion 14 — Operation Iraqi Freedom II'),
  ('San Diego PD', 'San Diego Police Department'),
  ('Mojave', 'Mojave Air & Space Port at Rutan Field — Permission Granted'),
  ('NASA', 'NASA — Meatball Insignia'),
  ('Rutledge', 'Rutledge Airborne — AT-802 SEAT Driver'),
  ('RutledgeAirborne', 'Rutledge Airborne — Air Tanker Flight Lead'),
  ('Rutledge Challenge Coin', 'Rutledge Airborne — AT-802 SEAT Driver Challenge Coin'),
  ('Spectre', 'AC-130 Spectre Gunship'),
  ('VMX-1', 'VMX-1 — Marine Operational Test and Evaluation Squadron One')
)
SELECT r.old_name, r.new_name, count(p.id) AS matching_rows
FROM renames AS r
LEFT JOIN public.viewer_patches AS p ON p.name = r.old_name
GROUP BY r.old_name, r.new_name
ORDER BY r.old_name;

-- Apply: run this entire transaction after reviewing the preview.
-- To test without saving, replace COMMIT with ROLLBACK before running.
BEGIN;

WITH renames(old_name, new_name) AS (
VALUES
  ('EdwardsAFBEdwards Air Force Base — Flight Test Heritage', 'Edwards Air Force Base — Flight Test Heritage'),
  ('ElectronicSecurityCommand', 'Electronic Security Command'),
  ('F22DemoTeam', 'Lockheed Martin F-22 Raptor'),
  ('F3', 'Fox 3 — Jet Warbirds USA'),
  ('F5NTigerII', 'Marine Adversaries — F-5N Tiger II'),
  ('FLAMCoinFront', 'Flying Leatherneck Aviation Museum — Marine Aviators for 113 Years'),
  ('KNKX5KFront', 'MCAS Miramar 2024 — Wings Over Miramar Flight Line 5K'),
  ('MALS13', 'Marine Aviation Logistics Squadron 13 — Ordnance'),
  ('HSL-44 Det 5 MEF-294', 'HSL-44 Detachment 5 — USS Briscoe, 1994'),
  ('HSL-44_plane_captain', 'HSL-44 — SH-60B Seahawk Plane Captain'),
  ('Naval Mobile Construction Battalion 14', 'Naval Mobile Construction Battalion 14 — Operation Iraqi Freedom II'),
  ('San Diego PD', 'San Diego Police Department'),
  ('Mojave', 'Mojave Air & Space Port at Rutan Field — Permission Granted'),
  ('NASA', 'NASA — Meatball Insignia'),
  ('Rutledge', 'Rutledge Airborne — AT-802 SEAT Driver'),
  ('RutledgeAirborne', 'Rutledge Airborne — Air Tanker Flight Lead'),
  ('Rutledge Challenge Coin', 'Rutledge Airborne — AT-802 SEAT Driver Challenge Coin'),
  ('Spectre', 'AC-130 Spectre Gunship'),
  ('VMX-1', 'VMX-1 — Marine Operational Test and Evaluation Squadron One')
)
UPDATE public.viewer_patches AS p
SET name = r.new_name
FROM renames AS r
WHERE p.name = r.old_name
RETURNING p.id, p.slug, r.old_name, p.name AS new_name;

COMMIT;
