-- Seven identified entries from the second screenshot.
-- Raiders and RutledgeCoinBack are intentionally excluded: identity/image unconfirmed.
-- Single self-contained statement; run the entire WITH ... UPDATE together.
-- Updates organization, category, location, and history; names remain unchanged.
-- If any included name is missing or duplicated, no rows are updated.
-- Successful execution returns seven rows.

WITH metadata(name, organization, category, location, history) AS (
VALUES
  ('Mojave Air & Space Port at Rutan Field — Permission Granted',
   'Mojave Air & Space Port',
   'Aviation / Flight Test / Commercial Spaceflight',
   'Mojave, California',
   'Mojave Air & Space Port is associated with experimental aviation and commercial spaceflight. On June 21, 2004, SpaceShipOne launched from Mojave with pilot Mike Melvill, becoming the first privately developed crewed spacecraft to reach space. The program later won the Ansari X Prize. This patch’s stars, aircraft motif, and “Permission Granted” slogan celebrate Mojave’s culture of flight testing and exploration.'),
  ('Naval Mobile Construction Battalion 14 — Operation Iraqi Freedom II',
   'U.S. Navy Reserve — Naval Mobile Construction Battalion 14, Seabees',
   'Navy / Seabees / Deployment and Memorial',
   'Jacksonville, Florida; Iraq deployment',
   'Known as the “Pride of Dixie,” NMCB 14 deployed to Iraq in 2004 during Operation Iraqi Freedom II, providing construction support to military operations. Seven battalion members were killed in attacks near Ramadi that April and May. The patch combines the American flag, the battalion number, and deployment designation; its seven crosses appear to honor those fallen Seabees.'),
  ('Rutledge Airborne — Air Tanker Flight Lead',
   'Rutledge Airborne Applications',
   'Aerial Firefighting / Flight Lead Patch',
   'United States — mobile wildfire operations',
   'This Rutledge Airborne patch features two tanker aircraft above flames and the designation “Air Tanker Flight Lead.” Its wording highlights leadership and coordination within aerial firefighting operations. Rutledge supplies single-engine air tankers that support wildfire suppression through water and retardant drops. The image establishes the patch’s company and operational theme, although its issue date and specific qualification requirements are unconfirmed.'),
  ('Rutledge Airborne — AT-802 SEAT Driver',
   'Rutledge Airborne Applications',
   'Aerial Firefighting / Pilot Patch',
   'United States — mobile wildfire operations',
   '“SEAT” stands for Single Engine Air Tanker. This patch features the Air Tractor AT-802 and celebrates pilots who deliver water or retardant during wildfire operations. Rutledge Airborne Applications has provided contracted aerial firefighting support, including a Nevada Division of Forestry partnership announced in 2022. The aircraft and flames connect the design directly to the company’s firefighting mission.'),
  ('Rutledge Airborne — AT-802 SEAT Driver Challenge Coin',
   'Rutledge Airborne Applications',
   'Aerial Firefighting / Challenge Coin',
   'United States — mobile wildfire operations',
   'This challenge coin uses the same AT-802 aircraft, flames, and “SEAT Driver” wording as the associated pilot patch. Its design celebrates the single-engine air tanker community and the pilots supporting wildfire suppression. Rutledge’s documented firefighting work provides the organizational context, while the coin’s production date, recipient, and circumstances of presentation cannot be established from the photograph.'),
  ('San Diego Police Department',
   'City of San Diego — Police Department',
   'Law Enforcement / Municipal Police',
   'San Diego, California',
   'The San Diego Police Department was established on May 16, 1889, replacing the city’s earlier marshal system. Joseph Coyne became its first police chief the following month. The department expanded alongside San Diego, adopting motorcycle patrols and radio communications as policing evolved. This shoulder patch displays the city’s civic imagery and identifies officers serving the San Diego community.'),
  ('VMX-1 — Marine Operational Test and Evaluation Squadron One',
   'U.S. Marine Corps — Marine Operational Test and Evaluation Squadron One',
   'Marine Corps / Aviation Test and Evaluation',
   'Marine Corps Air Station Yuma, Arizona',
   'VMX-1 traces its origins to VMX-22, established in 2003 to conduct operational testing of the MV-22 Osprey. The squadron relocated to Yuma in 2015 and became VMX-1 in 2016 as its responsibilities expanded across Marine aviation. Its work evaluates aircraft, systems, and tactics for operational use. The winged-lion emblem represents the squadron’s identity within the Marine aviation testing community.')
),
match_counts AS (
  SELECT m.name, count(p.id) AS matching_rows
  FROM metadata AS m
  LEFT JOIN public.viewer_patches AS p ON p.name = m.name
  GROUP BY m.name
)
UPDATE public.viewer_patches AS p
SET organization = m.organization,
    category = m.category,
    location = m.location,
    history = m.history
FROM metadata AS m
WHERE p.name = m.name
  AND NOT EXISTS (
    SELECT 1 FROM match_counts WHERE matching_rows <> 1
  )
RETURNING p.id, p.name, p.organization, p.category, p.location, p.history;
