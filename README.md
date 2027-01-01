# Topological Machine Learning Framework for Phase Portrait Classification of Nonlinear Dynamical Systems

**Research code accompanying the published article in Mathematics (MDPI), 2026.**

[![Publication](https://img.shields.io/badge/Journal-Mathematics%20(MDPI)-blue)](https://doi.org/10.3390/math14111939)
[![DOI](https://img.shields.io/badge/DOI-10.3390%2Fmath14111939-green)](https://doi.org/10.3390/math14111939)
[![MATLAB](https://img.shields.io/badge/MATLAB-Implementation-orange)](https://www.mathworks.com/products/matlab.html)
[![Python](https://img.shields.io/badge/Python-Implementation-blue?logo=python)](https://www.python.org/)

**Article:** [Topological Machine Learning Framework for Phase Portrait Classification of Nonlinear Dynamical Systems](https://www.mdpi.com/2227-7393/14/11/1939)

**Authors:** Syeda Irfa Fatima, Waqar Hussain Shah, Hasan Raza Mirza, Juan Hugo García López, Cinthia Guadalupe Mata Ramírez, Héctor Eduardo Gilardi-Velázquez, Rider Jaimes Reátegui, and Guillermo Huerta-Cuellar.

**DOI:** [10.3390/math14111939](https://doi.org/10.3390/math14111939)

---

## Graphical Overview

<p align="center">
  <img src="Figures/TDAmodel.png" alt="Graphical overview of the proposed topological machine learning framework" width="90%">
</p>

---

## Overview

This repository provides the MATLAB and Python implementations of the topological machine learning framework presented in the published article.

The framework combines **cubical persistent homology** and **machine learning** to classify phase portraits of nonlinear dynamical systems into periodic and chaotic classes.

Four dynamical systems are investigated:

- Mathieu–Duffing system
- Lorenz system
- Chua system
- Erbium-Doped Fiber Laser (EDFL)

## Methodology

The computational workflow consists of the following steps:

1. **Dynamical system simulation:** Generate phase portraits using MATLAB implementations.
2. **Image preprocessing:** Convert phase portraits into grayscale images of \(512 \times 512\) pixels.
3. **Cubical persistent homology:** Compute zero-dimensional (\(H_0\)) and one-dimensional (\(H_1\)) persistence diagrams.
4. **Topological feature extraction:** Calculate Betti curves from the persistence diagrams.
5. **Machine learning classification:** Use topological features to distinguish periodic and chaotic phase portraits.
6. **Performance evaluation:** Assess classification using accuracy, sensitivity, specificity, precision, and F1-score.

## Machine Learning Algorithms

The classification implementations include:

- XGBoost
- Support Vector Machine (SVM)
- K-Nearest Neighbors (KNN)
- Gaussian Naïve Bayes (GNB)
- Random Forest (RF)

The notebooks also include cross-validation and t-SNE feature visualization.

## Repository Structure

```text
Repository/
│
├── Chua system/             # MATLAB implementation
├── EDF Laser/               # MATLAB implementation
├── lorenz system/           # MATLAB implementation
│
├── Python files/
│   ├── Chua system/
│   ├── EDF Laser/
│   ├── lorenz system/
│   └── Mathiew Duffing system/
│
├── Figures/
│   └── Graphical_Overview.png
│
├── README.md
├── CITATION.cff
└── LICENSE
```

## Software and Libraries

**MATLAB:** Numerical simulation and phase portrait generation.

**Python:** Topological feature extraction and machine learning.

Main Python libraries:

- NumPy
- OpenCV
- Matplotlib
- Pandas
- scikit-learn
- XGBoost
- GUDHI
- Persim
- Cripser

## Reproducing the Results

1. Clone or download this repository.
2. Navigate to the desired dynamical system folder.
3. Run the corresponding MATLAB simulation to generate phase portraits.
4. Open the Python Jupyter notebooks.
5. Execute the cubical homology notebook to calculate persistence diagrams and Betti curves.
6. Execute the machine learning notebook to perform classification and evaluate the results.

**Note:** The original phase portrait datasets and generated feature files may need to be provided separately. Check the notebook input paths before execution.

## Citation

If you use this repository or its methodology, please cite the original publication:

```bibtex
@article{Fatima2026Topological,
  author  = {Fatima, Syeda Irfa and Shah, Waqar Hussain and
             Mirza, Hasan Raza and García López, Juan Hugo and
             Mata Ramírez, Cinthia Guadalupe and
             Gilardi-Velázquez, Héctor Eduardo and
             Jaimes Reátegui, Rider and Huerta-Cuellar, Guillermo},
  title   = {Topological Machine Learning Framework for Phase Portrait
             Classification of Nonlinear Dynamical Systems},
  journal = {Mathematics},
  year    = {2026},
  volume  = {14},
  number  = {11},
  pages   = {1939},
  doi     = {10.3390/math14111939}
}
```

For citation metadata, see [`CITATION.cff`](CITATION.cff).

## License

See the [`LICENSE`](LICENSE) file for licensing terms.
