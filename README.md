# Provider Exclusion Screening in Kenya's Social Health Authority

An independent case study of how Kenya bars health facilities from its national health insurance scheme, where the process leaves gaps, and how a national provider exclusion list, modeled on the US OIG List of Excluded Individuals/Entities (LEIE), could close them.

**Main finding:** adjusted for the number of contracted facilities, Mandera County's suspension rate was about 4.6 times the national rate (3.8 vs 0.8 per 100 facilities), while Nairobi's high raw count mostly reflected its size.

**Interactive chart:** [SHA suspensions per 100 contracted facilities, by county (Tableau Public)](https://public.tableau.com/views/KenyaSHASuspensionRates/SHAsuspensionsper100contractedfacilitiesbycountyAug2025)

## Data

| File | What it holds | Source |
| --- | --- | --- |
| `data/sha_suspended_facilities_aug2025.csv` | 85 facilities suspended by the Social Health Authority (SHA) in August 2025: name, county, registration number, notice date, Gazette issue and notice number | Kenya Gazette [No. 168, 7 Aug 2025](https://new.kenyalaw.org/akn/ke/officialGazette/2025-06-07/168/eng@2025-08-07/source) (Notice 10944, 40 facilities) and [No. 180, 26 Aug 2025](https://new.kenyalaw.org/akn/ke/officialGazette/2025-08-26/180/eng@2025-08-26/source.pdf) (Notice 12003, 45 facilities) |
| `data/sha_contracted_facilities_by_county.csv` | SHA-contracted facilities in all 47 counties, by ownership (government, private, faith-based, NGO) | [SHA contracted facilities page](https://www.sha.go.ke/contracted-facilities/), copied December 2026 |
| `results/suspension_rates_by_county.csv` | Suspensions per county, by notice, with the rate per 100 contracted facilities | Output of `sql/analysis.sql` |

Facilities were suspended for **alleged** fraud under section 48(6) of the Social Health Insurance Act, 2023. Inclusion here is not a finding of wrongdoing, and some facilities may since have been reinstated.

## Method

The two Gazette schedules were transcribed into one table, one row per facility, and county names were standardized (for example "Homabay" to "Homa Bay"). The tables were loaded into SQLite and analyzed with the queries in `sql/analysis.sql`: counts by county, counts by notice, and a join to the contracted-facility counts to compute rates.

## Findings

| County | Suspended | Contracted facilities | Per 100 |
| --- | --- | --- | --- |
| Mandera | 18 | 476 | 3.8 |
| Homa Bay | 12 | 346 | 3.5 |
| Kisii | 7 | 286 | 2.4 |
| Bungoma | 6 | 282 | 2.1 |
| Nairobi | 11 | 738 | 1.5 |
| Wajir | 4 | 322 | 1.2 |
| **Kenya** | **85** | **10,228** | **0.8** |

1. **Mandera's rate is about 4.6 times the national rate.** Homa Bay follows at 3.5 per 100.
2. **Four counties stand out:** Mandera, Homa Bay, Kisii and Bungoma had 43 suspensions across 1,390 facilities, 3.1 per 100.
3. **Nairobi's count reflects its size.** It had the third-most suspensions (11) but the most facilities (738), so its rate is mid-table.
4. **The five counties the Ministry of Health flagged in April 2026** (Mandera, Homa Bay, Kisii, Bungoma, Wajir) already held 47 of the 85 August 2025 suspensions (55%).
5. **Wajir is the exception:** flagged in April 2026, but below most counties in the August 2025 rate (1.2).
6. **The second round reached further:** facilities in 12 counties on 7 August, 18 on 26 August. Mandera and Homa Bay were hit in both rounds.

## Gaps in the current process

1. **Gazette notices give no reason or end date,** and are published only as PDFs.
2. **Doctors and clinical officers are not named in the Gazette.** Their SHA access was withdrawn and they were referred to their councils, but only facilities appear in the notices.
3. **No reinstatement notices were found.** In 2025 the private hospitals association RUPHA reported that a system bug restored SHA portal access to all suspended facilities ([Kenyans.co.ke](https://www.kenyans.co.ke/news/116179-rupha-claims-system-bug-reinstated-suspended-facilities-sha-portal)).
4. **There is no single list** that other insurers or employers can screen against.

## Proposed design: a national provider exclusion list

| Gap | Design fix |
| --- | --- |
| No reason or end date; PDF only | Reason code, start date and end date on every entry; a monthly downloadable CSV and a searchable page |
| Professionals not named | Individuals listed by license number, fed by the Kenya Medical Practitioners and Dentists Council, the Clinical Officers Council and the Nursing Council |
| Reinstatements unpublished | Reinstatement recorded on the list with date and authority; portal access and claims payment follow the list |
| No list for other payers | The same public list, screened by insurers in the Joint Anti-Fraud Action at enrollment and monthly |

National ID numbers would be used for matching inside the system and never published. Counties with suspension rates well above the national rate would receive more frequent audits.

## Caveats

- SHA's page shows contracted facilities today, not in August 2025, so rates are approximate.
- SHA's county table is internally inconsistent: Mandera totals 570 facilities by level but 476 by ownership, and many counties show similar gaps. Rates here use ownership totals.
- Only the two August 2025 Gazette notices are included. Later suspensions, such as the April 2026 hospital closures, are not yet in the data.

## Related legal sources

- [Social Health Insurance Act, 2023](https://new.kenyalaw.org/akn/ke/act/2023/16/eng@2023-11-24), section 48(6): suspended providers must be named in the Gazette
- [Social Health Insurance Regulations, 2024](https://new.kenyalaw.org/akn/ke/act/ln/2024/49/eng@2025-02-28), regulation 63(b): no claims paid to suspended providers

---

By Stephen Herron, December 2026. Data compiled from public Government of Kenya sources.
