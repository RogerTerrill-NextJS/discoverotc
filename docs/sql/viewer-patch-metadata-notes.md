# Patch metadata import

1. Run `rename-viewer-patches.sql` first.
2. Run the read-only `preview-viewer-patch-metadata.sql`. Each name must show exactly one matching row. The preview contains previous and proposed field values; export it before applying if you want to retain the originals.
3. Run all of `update-viewer-patch-metadata.sql` together in Supabase SQL Editor. Any missing or duplicate name aborts the entire transaction. If an error leaves a transaction open, run `ROLLBACK;` before retrying.

The import covers 28 photographed pieces from the recent batches and updates `organization`, `category`, `location`, and `history`. It preserves names, stories, slugs, image paths, active status, and other unrelated columns. The existing `updated_at` trigger runs for changed rows. Re-running with identical metadata performs no updates.

Unknown organization/location fields for Raiders, and the unknown branch location for MillionAiress, are NULL in the import and preserve existing database values. The owner identified MillionAiress as a Million Air FBO patch; its organization and history now reflect that attribution. Raiders retains an uncertain identity. RutledgeCoinBack is excluded because its reverse image was not processed. Names and dates appearing on images are transcriptions, not independent proof of provenance. Categories are editorial labels for the Patch Wall, not official military classifications. Program/base locations are historical associations and do not identify where an individual patch was manufactured.

The F-22 patch is attributed to the Lockheed Martin aircraft program, not an unconfirmed demonstration team. The F-5 entry uses the broader Marine adversary community rather than asserting an individual squadron. The Miramar 5K item is described as a commemorative medal rather than a military insignia.

## Research references

**49th Security Forces Squadron — Strength and Honor**

- [Source](https://www.holloman.af.mil/About/Units/49th-Mission-Support-Group/)

**964th Airborne Warning and Control Squadron — Phoenix Warriors**

- [Source](https://www.552acw.acc.af.mil/Portals/109/Docs/AFD-070517-082.pdf)

**B Company, 2-149th Aviation Regiment — “Red River”**

- [Source](https://www.dvidshub.net/news/105635/bravo-company-2-149th-gsab-lifts-off-make-history-once-more)
- [Source](https://www.dvidshub.net/image/170038/red-river-place-dedication)

**B-52 061 — Edwards Memorial**

- [Source](https://www.edwards.af.mil/News/Display/Article/4530827/air-force-honors-b-52-crew-during-memorial-service-at-edwards-afb/)

**CAL FIRE — California Department of Forestry and Fire Protection**

- [Source](https://www.fire.ca.gov/about/our-organization)

**DROID — Dryden Remotely Operated Integrated Drone**

- [Source](https://www.nasa.gov/image-article/droid-dryden-remotely-operated-integrated-drone-8/)

**Edwards Air Force Base — Flight Test Heritage**

- [Source](https://www.edwards.af.mil/About/Fact-Sheets/Display/Article/393907/edwards-history/)

**Electronic Security Command**

- [Source](https://www.dafhistory.af.mil/Sandbox/Fact-Sheets/Display/Article/433911/air-force-intelligence-command/)

**Lockheed Martin F-22 Raptor**

- [Source](https://www.lockheedmartin.com/en-us/news/features/history/f-22.html)

**Fox 3 — Jet Warbirds USA**

- Visual identification from the supplied screenshot; exact issuer unconfirmed.

**Marine Adversaries — F-5N Tiger II**

- [Source](https://www.marforres.marines.mil/Units/4th-Marine-Aircraft-Wing/Marine-Aircraft-Group-41/Marine-Fighter-Training-Squadron-401/)

**Flying Leatherneck Aviation Museum — Marine Aviators for 113 Years**

- [Source](https://www.flyingleathernecks.org/museum)
- [Source](https://www.marines.mil/News/News-Display/Article/557154/flying-leatherneck-aviation-museum-keeps-95-year-old-history-flying/)

**MCAS Miramar 2024 — Wings Over Miramar Flight Line 5K**

- [Source](https://miramar.usmc-mccs.org/news/wingsovermiramar)

**Marine Aviation Logistics Squadron 13 — Ordnance**

- [Source](https://www.mcasyuma.marines.mil/News/Article/Article/549860/mals-13-dedicated-to-destruction/)

**MillionAiress**

- Million Air FBO attribution supplied by the collection owner.
- [Million Air company history](https://www.millionair.com/our-story/)
- Specific branch and issue date unconfirmed.

**HSL-44 Detachment 5 — USS Briscoe, 1994**

- [Source](https://www.history.navy.mil/research/histories/naval-aviation-history/insignias/navy-squadron-insignia/hsl-insignia.html)
- [Source](https://navalaviationnews.navy.mil/Portals/59/Documents/2019_00Winter.pdf)

**HSL-44 — SH-60B Seahawk Plane Captain**

- [Source](https://navalaviationnews.navy.mil/Portals/59/Documents/2019_00Winter.pdf)

**NASA ER-2 — The Near-Space Plane**

- [Source](https://www.nasa.gov/centers-and-facilities/armstrong/er-2-aircraft/)

**Naval Mobile Construction Battalion 14 — Operation Iraqi Freedom II**

- [Source](https://www.necc.usff.navy.mil/Organization/Operational-Forces/SEABEES/NCB-14/History/)

**San Diego Police Department**

- [Source](https://www.sandiego.gov/police/about/history)

**Mojave Air & Space Port at Rutan Field — Permission Granted**

- [Source](https://www.mojaveairport.com/home-page/page/breaking-boundaries-first-private-leap-space)

**NASA — Meatball Insignia**

- [Source](https://www.nasa.gov/history/symbols-of-nasa/)

**Raiders**

- [Source](https://marinepatches.com/products/official-vmgr-352-raiders-skull-patch) — tentative identification only

**Rutledge Airborne — AT-802 SEAT Driver**

- [Source](https://forestry.nv.gov/happening-now/news/rutledge)

**Rutledge Airborne — Air Tanker Flight Lead**

- [Source](https://forestry.nv.gov/happening-now/news/rutledge)

**Rutledge Airborne — AT-802 SEAT Driver Challenge Coin**

- [Source](https://forestry.nv.gov/happening-now/news/rutledge)

**AC-130 Spectre Gunship**

- [Source](https://www.nationalmuseum.af.mil/Visit/Museum-Exhibits/Fact-Sheets/Display/Article/195863/gunship-ii-spectre/)

**VMX-1 — Marine Operational Test and Evaluation Squadron One**

- [Source](https://www.aviation.marines.mil/Portals/11/2018%20AvPlan%20FINAL.pdf)

