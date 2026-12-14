# Predicting apartment prices in Tbilisi

Machine Learning, Project 1: supervised learning (regression).

Author: Mihajlo Madić (indeks 2119)

The goal is to predict the asking price per square metre (`price_per_m2_usd`) of an apartment listed for sale in Tbilisi, Georgia, from its characteristics (area, rooms, floor, condition, building status) and location (neighborhood, coordinates, distances to the centre, metro, parks, schools and hospitals, and nearby cafés and shops). The project compares a baseline, individual models, boosting, and stacking, examines dimensionality reduction, and tests whether the best models differ significantly on a held-out test set.

## Results

- Notebook: [notebooks/tbilisi-apartment-prices.ipynb](notebooks/tbilisi-apartment-prices.ipynb) *(in progress)*
- Rendered with Quarto: [notebooks/tbilisi-apartment-prices.html](notebooks/tbilisi-apartment-prices.html) *(in progress)*

## Data

[Tbilisi Apartment Listings + OSM Features (2026)](https://www.kaggle.com/datasets/loremiiipsum/tbilisi-apartment-listings-osm-features-2026), Kaggle, CC BY 4.0: 4,700 listings scraped from myhome.ge in May 2026, with OpenStreetMap features. Download instructions: [data/README.md](data/README.md).

## More

- [Environment and reproduction](ENVIRONMENT.md)
- [Assignment](requirements/professor.md) and [checklist](requirements/checklist.md)
- [Project record](PROJECT.md) and [dataset selection notes](docs/dataset-selection.md)
