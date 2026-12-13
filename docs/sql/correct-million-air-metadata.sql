-- Optional standalone correction if the full metadata import was already applied.
-- Keeps the current name key and location; updates only this piece's known metadata.
BEGIN;
LOCK TABLE public.viewer_patches IN SHARE ROW EXCLUSIVE MODE;
DO $million_air$
BEGIN
  IF (SELECT count(*) FROM public.viewer_patches WHERE name = 'MillionAiress') <> 1 THEN
    RAISE EXCEPTION 'Expected exactly one viewer_patches row named MillionAiress.';
  END IF;
END;
$million_air$;

UPDATE public.viewer_patches
SET organization = 'Million Air — Fixed-Base Operator (FBO) network',
    category = 'Civil Aviation / Fixed-Base Operator / Promotional Patch',
    history = 'This “Million Airess” patch is associated with Million Air FBO and features pin-up artwork inspired by aviation nose art. Million Air began in 1984 as a single-location fixed-base operation in the Dallas, Texas, area before developing into a wider FBO network serving private and business aviation. The specific branch and production date of this patch remain unconfirmed.'
WHERE name = 'MillionAiress'
RETURNING id, name, organization, category, location, history;

COMMIT;
