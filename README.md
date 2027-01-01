# Topological Machine Learning Framework for Phase Portrait Classification of Nonlinear Dynamical Systems

**Official research repository accompanying the published open-access article in Mathematics (MDPI).**

<p align="center">
  <a href="https://www.mdpi.com/2227-7393/14/11/1939">
    <img src="https://img.shields.io/badge/Publication-Mathematics%20(MDPI)-blue" alt="Publication">
  </a>
  <a href="https://doi.org/10.3390/math14111939">
    <img src="https://img.shields.io/badge/DOI-10.3390%2Fmath14111939-green" alt="DOI">
  </a>
  <img src="https://img.shields.io/badge/Access-Open%20Access-brightgreen" alt="Open Access">
</p>

## Published Article

**Title:** Topological Machine Learning Framework for Phase Portrait Classification of Nonlinear Dynamical Systems

**Authors:**

- Syeda Irfa Fatima
- Waqar Hussain Shah
- Hasan Raza Mirza
- Cinthia Guadalupe Mata Ramírez
- Juan Hugo García López
- Héctor Eduardo Gilardi-Velázquez
- Rider Jaimes Reátegui
- Guillermo Huerta-Cuellar

**Affiliations:**

1. Department of Computing, Riphah International University, Islamabad, Pakistan.
2. Centro Universitario de los Lagos, Universidad de Guadalajara, Lagos de Moreno, Mexico.
3. Facultad de Ingeniería, Universidad Panamericana, Aguascalientes, Mexico.

**Publication details:**

- **Journal:** Mathematics
- **Year:** 2026
- **Volume:** 14
- **Issue:** 11
- **Article number:** 1939
- **Publication date:** 2 June 2026
- **DOI:** [10.3390/math14111939](https://doi.org/10.3390/math14111939)
- **Article:** [Read the full publication on MDPI](https://www.mdpi.com/2227-7393/14/11/1939)
- **Special Issue:** Mathematical Modelling of Nonlinear Dynamical Systems, 2nd Edition.

---

## Graphical Overview

<p align="center">
  <img src="TDAmodel.png" alt="Graphical overview of the published topological machine learning framework" width="90%">
</p>

---

## Repository Overview

This repository contains the MATLAB and Python implementations associated with the published research. It provides the computational codes for numerical simulation, phase portrait analysis, topological feature extraction, and machine learning classification of nonlinear dynamical systems.

The study investigates four dynamical systems:

- Mathieu–Duffing system
- Lorenz system
- Chua system
- Erbium-Doped Fiber Laser (EDFL)

## Computational Framework

The proposed framework combines cubical persistent homology with machine learning to distinguish periodic and chaotic dynamical behaviours from phase portrait images.

The computational workflow consists of:

1. **Numerical simulations:** Generation of dynamical trajectories and phase portraits.
2. **Image preprocessing:** Conversion of phase portrait images into grayscale representations.
3. **Cubical persistent homology:** Computation of zero-dimensional (\(H_0\)) and one-dimensional (\(H_1\)) persistence diagrams.
4. **Topological feature extraction:** Transformation of persistence information into Betti curves.
5. **Machine learning classification:** Classification of phase portraits into periodic and chaotic categories.
6. **Performance evaluation:** Assessment of classification results using standard performance metrics and cross-validation.

## Repository Structure

```text
topological-machine-learning-phase-portrait-classification/
│
├── Chua system/
│   └── MATLAB implementation
│
├── EDF Laser/
│   └── MATLAB implementation
│
├── lorenz system/
│   └── MATLAB implementation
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

## Implementation and Reproducibility

The repository provides separate MATLAB and Python implementations for the investigated dynamical systems.

- **MATLAB codes:** Numerical integration, dynamical system simulations, and phase portrait generation.
- **Python notebooks:** Cubical persistent homology, persistence diagrams, Betti curve computation, topological feature processing, and machine learning classification.

The corresponding notebooks and source files are organized by dynamical system. Input datasets and generated feature files may need to be provided separately, according to the paths specified in the implementations.

## Citation

If you use this repository or build upon the methodology presented in this work, please cite the original publication:

```bibtex
@article{fatima2026topological,
  title={Topological Machine Learning Framework for Phase Portrait Classification of Nonlinear Dynamical Systems},
  author={Fatima, Syeda Irfa and Shah, Waqar Hussain and Mirza, Hasan Raza and Ram{\'\i}rez, Cinthia Guadalupe Mata and L{\'o}pez, Juan Hugo Garc{\'\i}a and Gilardi-Vel{\'a}zquez, H{\'e}ctor Eduardo and Jaimes Re{\'a}tegui, Rider and Huerta-Cuellar, Guillermo},
  journal={Mathematics},
  volume={14},
  number={11},
  pages={1939},
  year={2026},
  publisher={MDPI}
}
```


## License

See the [`LICENSE`](LICENSE) file for the applicable terms of use and distribution.
