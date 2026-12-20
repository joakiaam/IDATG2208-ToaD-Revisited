# Trees on a Diet Revisited
Created as a portfolio assignment for the corse *IDATG2208 - Introduction to machinelearning* at NTNU.

Gradient-boosted tree ensembles are accurate on tabular data but large. ToaD (Trees on a Diet)
adds penalties during LightGBM training that reward reusing features and split thresholds already
in the ensemble, and stores the result in a compact bit-level layout. The authors report  the same
accuracy as LightGBM with 4–16× smaller models.

This repo revisiting the idea and tests the authors claims, that ToaD gets same accuracy with 4--16
times less memory compared to other methods.

## Run
Scripts tested on Mac and Linux, and *Windows Subsystem for Linux*

Trained models are cached in results/cache/. An interrupted run picks up where it stopped. Delete the cache to retrain from scratch.

On an `AMD Ryzen 7 9700X, 32GB DDR5` both notebook takes a between 1 and 2 hours to run.

### Requirements
* uv
* git
* cmake
* C++ compiler

### Setup
The `setup.sh` file pulls the *ToaD* repo as a git submodule, initializing a python environment
and builds the c++ library.
```bash
./setup.sh
```

### Reproduce
`reproduce.sh` runs all notebooks in `notebooks/` in place, so their saved outputs get replaced.
```bash
./reproduce.sh
```

### Setup and reproduce
`setup_and_reproduce.sh` runs both `setup.sh` and `reproduce.sh` scripts.
```bash
./setup_and_reproduce.sh
```

## Layout
```
notebooks/      experiments (run ToaD.ipynb first)
python/data.py  downloads both datasets, makes the seeded 80/20 splits
data/raw/       datasets (downloaded)
results/        CSVs and figures; results/cache = trained models
external/       LightGBM-ToaD submodule
```

## Datasets
* California housing (regression, 20,640 rows) and Covertype binary (581,012 rows).
* Seed 42 gives exactly the authors' train/test split.
* sklearn's usual download link for California housing returns a 403 error, so the code gets the same data from OpenML 537 instead. That would surprise anyone who reads the code.

## References
https://github.com/TinyAIoT/LightGBM-ToaD
