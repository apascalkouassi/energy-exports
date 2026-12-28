# Energy Price Shocks and Export Competitiveness in Energy-Intensive European Manufacturing

**Status:** In development — design and data inventory phase. No estimates or results yet.

## Research question
How do energy price shocks affect the export performance of energy-intensive
manufacturing industries in Europe, and are more energy-intensive industries
disproportionately affected?

## Design (provisional)
- Core annual panel, 2015–2024: country × HS4 product × year (CEPII BACI),
  separating export quantities from unit values.
- Monthly extension to October 2026 (Comext) for the 2026 Iran/Hormuz episode,
  labelled provisional; monthly shock timing via TTF.
- Energy-intensive sectors: NACE 17, 20, 22, 23, 24. NACE 19 excluded
  (energy is the output there, not only an input).
- Exposure: pre-crisis (2018–19) sector energy intensity × country-year
  industrial energy price (Eurostat).
- Foreign demand absorbed by product×year fixed effects, alongside
  country×product and country×year effects; event-study pre-trends checked
  before any crisis interpretation.
- Sensitivity samples exclude destinations where war disrupted trade directly,
  so closed markets are not attributed to energy prices.

## Roadmap
Phase 0 (28 Dec 2026 – 5 Jan 2027): repository, data inventory,
HS→NACE concordance v1. Estimates follow in February; nothing here should be
read as a finding before then.

## Structure
- `R/` — scripts, numbered in run order
- `data/` — processed data (small, committed)
- `data-raw/` — raw downloads (never committed)
- `output/` — figures and tables
- `docs/` — decisions log and data inventory
