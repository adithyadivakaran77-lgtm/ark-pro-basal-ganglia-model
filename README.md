# ARK–PRO Basal Ganglia Model

Computational modelling of **Arkypallidal (ARK)** and **Prototypic (PRO)** neuronal populations in the external globus pallidus (GPe) using the adaptive exponential integrate-and-fire (AdEx) framework and the NEURON simulator.

## Project overview

The external globus pallidus (GPe) contains distinct neuronal subpopulations with different firing properties and connectivity. This project focused on modelling ARK and PRO neurons and reproducing their differential excitability using experimentally informed parameters.

The project included:

- Single-neuron modelling of ARK and PRO populations.
- Validation of firing behaviour and frequency–current relationships.
- AdEx-based neuronal mechanisms implemented in NEURON.
- Exploration of ARK/PRO connectivity within a broader basal-ganglia network model.
- Integration of additional basal-ganglia populations including STN, GPi, GPe, dMSN, iMSN, FSN, SNc/SNr and cholinergic interneurons in the network implementation.

## Repository structure

```text
models/
├── ARK/
│   ├── createcells_new.hoc
│   ├── stellateadex.mod
│   ├── pcscavolt.csv
│   └── validation/
│
└── PRO/
    ├── createcells_new.hoc
    ├── stellateadex.mod
    ├── pcscavolt.csv
    └── Validation/

network/
├── adex1.hoc
├── NETworknew.hoc
├── single.hoc
└── *.mod

docs/
└── Group_3_project_presentation.pptx
```

Generated NEURON compilation/build files are intentionally excluded from this repository. The source `.mod` and `.hoc` files are retained so that the models can be compiled and run in a compatible NEURON environment.

## Computational framework

The neuronal models use the adaptive exponential integrate-and-fire (AdEx) formalism. The project used experimentally informed differences between PRO and ARK neurons, including their distinct firing behaviour.

The broader network implementation contains model populations representing multiple basal-ganglia nuclei and pathways, including:

- dMSN / iMSN
- FSN
- GPe
- GPi
- STN
- SNc / SNr
- ChIN
- ARK
- PRO

## Validation

The repository contains separate ARK and PRO validation directories with the corresponding NEURON source files and recorded voltage data used during the project.

## Scientific background

Key experimental and modelling work informing the project included:

- Abdi et al. (2015), *Prototypic and Arkypallidal Neurons in the Dopamine-Intact External Globus Pallidus*. Journal of Neuroscience.
- Ketzef & Silberberg (2021), *Differential Synaptic Input to External Globus Pallidus Neuronal Subpopulations In Vivo*. Neuron.
- Mallet et al. (2012), *Dichotomous Organization of the External Globus Pallidus*. Neuron.
- Naud et al. (2008), *Firing patterns in the adaptive exponential integrate-and-fire model*. Biological Cybernetics.
- Okamoto et al. (2020), *Overlapping Projections of Neighboring Direct and Indirect Pathway Neostriatal Neurons to Globus Pallidus External Segment*. iScience.

## Reproducibility

This repository contains the source model files used in the project. Because NEURON version, platform, and compilation settings can affect execution, exact reproduction may require a compatible NEURON installation and environment configuration.

The repository deliberately does **not** include downloaded research papers, generated compilation artifacts, or unrelated reading material from the original project folder.

## Project context

This work was carried out as part of an academic group project in computational neuroscience.

