-- Kenya SHA provider suspensions: analysis queries (SQLite)
--
-- Setup: import data/sha_suspended_facilities_aug2025.csv as a table named suspensions,
-- and data/sha_contracted_facilities_by_county.csv as a table named contracted
-- (DB Browser for SQLite: File > Import > Table from CSV file, column names in first line).

-- 1. Row check: should return 85
SELECT COUNT(*) AS facilities
FROM suspensions;

-- 2. Suspensions by county
SELECT county, COUNT(*) AS suspended
FROM suspensions
GROUP BY county
ORDER BY suspended DESC;

-- 3. Suspensions by county, split by Gazette notice (7 Aug 2025 = issue 168, 26 Aug 2025 = issue 180)
SELECT county,
       SUM(CAST(gazette_issue AS INTEGER) = 168) AS aug_7,
       SUM(CAST(gazette_issue AS INTEGER) = 180) AS aug_26,
       COUNT(*) AS total
FROM suspensions
GROUP BY county
ORDER BY total DESC;

-- 4. Suspension rate per 100 SHA-contracted facilities, by county
SELECT s.county,
       COUNT(*) AS suspended,
       c.total AS contracted,
       ROUND(100.0 * COUNT(*) / c.total, 1) AS per_100
FROM suspensions s
JOIN contracted c ON s.county = c.county
GROUP BY s.county
ORDER BY per_100 DESC;

-- 5. National rate per 100 contracted facilities (about 0.8)
SELECT ROUND(100.0 * (SELECT COUNT(*) FROM suspensions)
             / (SELECT SUM(total) FROM contracted), 2) AS national_per_100;

-- 6. Share of suspensions in the five counties the Ministry of Health flagged in April 2026
SELECT SUM(county IN ('Mandera', 'Homa Bay', 'Kisii', 'Bungoma', 'Wajir')) AS flagged_counties,
       COUNT(*) AS all_suspensions,
       ROUND(100.0 * SUM(county IN ('Mandera', 'Homa Bay', 'Kisii', 'Bungoma', 'Wajir')) / COUNT(*), 0) AS pct
FROM suspensions;
