# Trees on a Diet Revisited
Gradient-boosted tree ensembles are accurate on tabular data but large. ToaD (Trees on a Diet)
adds penalties during LightGBM training that reward reusing features and split thresholds already
in the ensemble, and stores the result in a compact bit-level layout. The authors report  the same
accuracy as LightGBM with 4–16× smaller models.

This repo revisiting the idea and tests the authors claims, that ToaD gets same accuracy with 4--16
times less memory compared to other methods.

## Reproduce
Scripts tested on Mac and Linux, and *Windows Subsystem for Linux*
### Requirements
* uv
* git
* gcc
* cmake

### Setup
The `setup.sh` file pulls the *ToaD* repo as a git submodule, initializing a python environment
and builds the c++ library.
Run using:
```bash
bash setup.sh
```
or
```sh
sh setup.sh
```

### Reproduce
`reproduce.sh` runs all notebooks in the `/notebook` folder.
On an `AMD Ryzen 7 9700X, 32GB DDR5` both notebook takes a little more than 1 hour to run.
Run using:
```bash
bash reproduce.sh
```
or
```sh
sh reproduce.sh
```

### Setup and reproduce
`setup_and_reproduce.sh` runs both `setup.sh` and `reproduce.sh` scripts.
Run using:
```bash
bash setup_and_reproduce.sh
```
or
```sh
sh setup_and_reproduce.sh
```
