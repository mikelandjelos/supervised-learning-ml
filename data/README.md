# Dataset

Data files are not committed (`data/*` is gitignored). Place them as described below.

## Tbilisi Apartment Listings + OSM Features (2026)

- URL: <https://www.kaggle.com/datasets/loremiiipsum/tbilisi-apartment-listings-osm-features-2026>
- Creator: Kaggle user `loremiiipsum` ("Lorem Ipsum")
- License: Attribution 4.0 International (CC BY 4.0)
- Version: 1, last updated 4 June 2026; downloaded 13 December 2026
- Origin (per the author): apartment listings scraped from myhome.ge in May 2026, enriched with OpenStreetMap distances and counts
- File: `data/raw/tbilisi_apartments_kaggle.csv` (4,700 rows, 24 columns, 595,385 bytes)
- SHA-256: `785b4d340a24f5ba7dcf4310da732e89a453e0c5fefd2ed634bedadcd18f6580`

To obtain it, download the dataset archive from the URL above (or `kaggle datasets download loremiiipsum/tbilisi-apartment-listings-osm-features-2026`), unzip it, and move the CSV to `data/raw/`. Kaggle's public API also serves the archive without an account: `curl -L -o archive.zip https://www.kaggle.com/api/v1/datasets/download/loremiiipsum/tbilisi-apartment-listings-osm-features-2026`. Verify with `sha256sum data/raw/tbilisi_apartments_kaggle.csv`.

Column descriptions and first findings are in [docs/dataset-selection.md](../docs/dataset-selection.md).
