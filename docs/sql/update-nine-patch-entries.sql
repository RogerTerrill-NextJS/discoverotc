-- Single self-contained statement: no temporary table or session setup.
-- Run the complete WITH ... UPDATE statement together.
-- Requires exactly one existing row per name. If any name is missing or duplicated,
-- nothing is updated; use preview-nine-patch-entries.sql to identify the mismatch.
-- A successful update returns nine rows.

WITH metadata(name, organization, category, location, history) AS (
VALUES
  ('Electronic Security Command',
   'U.S. Air Force — Electronic Security Command',
   'Air Force / Intelligence / Electronic Warfare',
   'Kelly Air Force Base, San Antonio, Texas — historical headquarters',
   'Electronic Security Command succeeded the U.S. Air Force Security Service on August 1, 1979. Headquartered at Kelly Air Force Base, it belonged to the Air Force’s intelligence and electronic warfare lineage. On October 1, 1991, it became Air Force Intelligence Command. This patch preserves the Electronic Security Command name and heraldry from that historical period.'),
  ('Flying Leatherneck Aviation Museum — Marine Aviators for 113 Years',
   'Flying Leatherneck Aviation Museum',
   'Marine Corps / Aviation Heritage / Challenge Coin',
   'Southern California — historical locations at El Toro and Miramar; relocation to Irvine',
   'The Flying Leatherneck Aviation Museum preserves the history of Marine Corps aviation, including aircraft and the people who flew and maintained them. Established at MCAS El Toro in 1989, the museum later operated at Miramar and planned a return to the former El Toro site in Irvine. This coin’s “Marine Aviators for 113 Years” inscription celebrates the service’s aviation heritage, which dates to 1912.'),
  ('Fox 3 — Jet Warbirds USA',
   'Fox 3 / Jet Warbirds USA — wording on patch',
   'Aviation / Civilian Jet Warbirds',
   'United States — specific operating base unconfirmed',
   'This patch carries the names “Fox 3” and “Jet Warbirds USA,” together with an aircraft silhouette and a red-and-white checkerboard. Its design reflects civilian jet-warbird identity. The image does not establish a military squadron, founding date, or specific aircraft type, so those details remain unconfirmed.'),
  ('HSL-44 — SH-60B Seahawk Plane Captain',
   'U.S. Navy — Helicopter Antisubmarine Squadron (Light) 44',
   'Navy / Aviation Maintenance / Plane Captain',
   'Naval Station Mayport, Florida',
   'This patch recognizes the plane captain role within HSL-44’s SH-60B Seahawk community. Plane captains help prepare aircraft for flight through inspections, servicing, and ground handling. HSL-44 operated shipboard Seahawks from Mayport before later transitioning to the MH-60R as HSM-74. The aircraft silhouette and orange lettering connect the wearer’s maintenance responsibilities with the squadron’s helicopter mission.'),
  ('HSL-44 Detachment 5 — USS Briscoe, 1994',
   'U.S. Navy — Helicopter Antisubmarine Squadron (Light) 44, Detachment 5',
   'Navy / Naval Aviation / Deployment Patch',
   'Naval Station Mayport, Florida; deployed aboard USS Briscoe (DD-977)',
   'This patch identifies HSL-44 Detachment 5 aboard USS Briscoe and carries the inscription “MEF 2-94.” Established in 1986, HSL-44 operated SH-60B Seahawk helicopters supporting shipboard antisubmarine and surface warfare missions. The cartoon donkey and humorous slogan reflect the detachment’s individual identity. The precise deployment represented by “MEF 2-94” remains unconfirmed.'),
  ('Lockheed Martin F-22 Raptor',
   'Lockheed Martin — F-22 Raptor program',
   'Aviation / Aircraft Program',
   'Marietta, Georgia — first-flight and production association',
   'The F-22 Raptor first flew on September 7, 1997, at Marietta, Georgia. Developed as an air-superiority fighter for the U.S. Air Force, it combines stealth, advanced avionics, and high-performance flight capabilities. This patch bears Lockheed Martin branding and an overhead aircraft image. Its visible design identifies the aircraft program; it does not establish an affiliation with the F-22 Demonstration Team.'),
  ('Marine Adversaries — F-5N Tiger II',
   'U.S. Marine Corps — F-5N adversary aviation community',
   'Marine Corps / Adversary Aviation',
   'Marine Corps Air Station Yuma, Arizona — historical association',
   'The F-5N Tiger II supports Marine Corps adversary training by simulating opposing aircraft in air combat exercises. VMFT-401 at Yuma is a documented operator of the type. This patch carries “Marine Adversaries,” “F-5N Tiger II,” and “Est 1986,” consistent with the Marine adversary community’s heritage. Its wording does not explicitly identify an individual squadron, so the entry retains a broader community attribution.'),
  ('Marine Aviation Logistics Squadron 13 — Ordnance',
   'U.S. Marine Corps — Marine Aviation Logistics Squadron 13, Marine Aircraft Group 13',
   'Marine Corps / Aviation Logistics / Ordnance',
   'Marine Corps Air Station Yuma, Arizona',
   'Known as the “Black Widows,” MALS-13 provides aviation logistics support to Marine Aircraft Group 13. Its ordnance Marines maintain weapons systems and prepare ammunition needed by the group’s aircraft. This patch combines the squadron’s black widow imagery with “Ordnance” and “MALS 13,” identifying the weapons-support specialty within the larger aviation logistics organization.'),
  ('MCAS Miramar 2024 — Wings Over Miramar Flight Line 5K',
   'Marine Corps Community Services — MCAS Miramar',
   'Marine Corps / Community Event / Finisher Medal',
   'Marine Corps Air Station Miramar, San Diego, California',
   'The 2024 Wings Over Miramar Flight Line 5K took place on June 22 at MCAS Miramar. The event offered participants a run along the air station’s flight line. This commemorative medal carries the event name, year, and “Cleared for Takeoff” slogan, connecting the running event with Miramar’s aviation setting.')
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
