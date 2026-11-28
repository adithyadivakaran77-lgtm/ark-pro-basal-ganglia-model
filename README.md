# ARK–PRO Basal Ganglia Model

Computational modelling of **Arkypallidal (ARK)** and **Prototypic (PRO)** neuronal populations in the external globus pallidus (GPe) using the **adaptive exponential integrate-and-fire (AdEx)** model and the **NEURON** simulation environment.

## Project Overview

The external globus pallidus (GPe) contains distinct neuronal subpopulations with different electrophysiological properties and connectivity patterns. This project focused on developing computational models of **Arkypallidal (ARK)** and **Prototypic (PRO)** neurons and investigating their differential firing behaviour.

The project was motivated by experimental evidence showing that the GPe is not a homogeneous relay structure, but contains functionally distinct neuronal populations.

### Project objectives

- Develop single-neuron models of ARK and PRO neurons in the GPe.
- Reproduce experimentally observed firing characteristics using the AdEx framework.
- Validate the models using experimentally informed parameters and firing behaviour.
- Compare the excitability profiles of ARK and PRO neurons.
- Investigate the potential roles of ARK and PRO neurons within basal-ganglia action-selection pathways.

## Biological Background

The GPe was traditionally described as a relatively homogeneous component of the indirect pathway. Experimental studies have since identified distinct neuronal populations, including **Prototypic** and **Arkypallidal** neurons.

In the project literature:

- **Prototypic neurons** are characterized by relatively fast, tonic firing and project to downstream basal-ganglia structures including the STN and SNr.
- **Arkypallidal neurons** exhibit slower and distinct firing dynamics and provide feedback projections to the striatum.

These differences are important for understanding how basal-ganglia circuits regulate action selection and how their dynamics may change in Parkinson's disease.

## Computational Model

The project used the **adaptive exponential integrate-and-fire (AdEx)** framework to model the electrical behaviour of ARK and PRO neurons.

The model incorporates parameters describing:

- Membrane potential
- Membrane capacitance
- Leak conductance
- Leak reversal potential
- Spike threshold
- Slope factor
- Adaptation variables
- Adaptation coupling
- Adaptation time constant
- Input current

The model parameters were selected based on experimental and computational literature.

## Single-Neuron Modelling and Validation

Separate models were developed for the ARK and PRO neuronal populations using the adaptive exponential integrate-and-fire (AdEx) framework.

The final models reproduced distinct firing behaviours:

| Population | Modelled firing behaviour |
|---|---|
| **Prototypic (PRO)** | Tonic spiking |
| **Arkypallidal (ARK)** | Delayed accelerating firing |

### AdEx modelling

The AdEx framework was used to reproduce the distinct electrophysiological properties of the two GPe neuronal populations.

![AdEx model and neuronal firing](figures/adex_model.png)

### Model validation

The ARK and PRO models were evaluated against experimentally informed firing characteristics.

![Single-neuron model validation](figures/single_neuron_validation.png)

### Frequency–Current (F-I) relationship

The two populations showed distinct excitability profiles.

- **PRO neurons:** a steeper F-I relationship and higher firing rates with increasing input current.
- **ARK neurons:** a shallower F-I relationship with a higher current threshold and firing-frequency adaptation.

The F-I data presented in the project showed increasing firing rates with increasing input current for both populations, with substantially higher firing rates in the PRO model.

![Frequency-current relationship](figures/fi_relationship.png)

## ARK and PRO Connectivity

The project also examined the distinct connectivity of ARK and PRO populations within basal-ganglia pathways.

The literature reviewed for the project indicates differential synaptic inputs to the two populations, including:

- Strong input from indirect-pathway MSNs to Prototypic neurons.
- Selective input from direct-pathway MSNs to Arkypallidal neurons.
- Inhibitory interactions between Prototypic and Arkypallidal populations.

These connectivity differences provide a potential mechanism through which ARK and PRO neurons can contribute differently to action selection.

## Repository Structure

```text
ark-pro-basal-ganglia-model/
│
├── models/
│   ├── ARK/
│   │   ├── createcells_new.hoc
│   │   ├── pcscavolt.csv
│   │   ├── stellateadex.mod
│   │   └── validation/
│   │
│   └── PRO/
│       ├── createcells_new.hoc
│       ├── pcscavolt.csv
│       ├── stellateadex.mod
│       └── Validation/
│
├── network/
│   ├── ARKADEX.mod
│   ├── PROADEX.mod
│   ├── GPEADEX.mod
│   ├── GPIADEX.mod
│   ├── STNADEX.mod
│   ├── MSND1ADEX.mod
│   ├── MSND2ADEX.mod
│   ├── FSNADEX.mod
│   ├── SNCADEX.mod
│   ├── SNRADEX.mod
│   ├── CHIADEX.mod
│   ├── spikegen.mod
│   ├── NETworknew.hoc
│   ├── single.hoc
│   └── adex1.hoc
│
├── docs/
│   └── Group_3_project_presentation.pptx
│
├── README.md
└── .gitignore
```

## Software

- **NEURON**
- **HOC**
- **MOD mechanism files**
- Adaptive exponential integrate-and-fire (AdEx) modelling framework

## Future Directions

The final project identified several directions for extending the model:

1. Incorporating the ARK and PRO neuron models into a larger basal-ganglia network.
2. Comparing neuronal activity under healthy and dopamine-depleted/Parkinsonian conditions.
3. Investigating how changes in ARK and PRO activity influence basal-ganglia pathway dynamics and pathological action selection.

These extensions were identified as future work and are not presented here as completed analyses.

## References

Abdi, A., et al. (2015). *Prototypic and Arkypallidal Neurons in the Dopamine-Intact External Globus Pallidus*. Journal of Neuroscience, 35(17), 6667–6688.

Ketzef, M., & Silberberg, G. (2021). *Differential Synaptic Input to External Globus Pallidus Neuronal Subpopulations In Vivo*. Neuron, 109(3), 516–529.e4.

Mallet, N., et al. (2012). *Dichotomous Organization of the External Globus Pallidus*. Neuron, 74(6), 1075–1086.

Mallet, N., et al. (2019). *Cellular and Synaptic Dysfunctions in Parkinson’s Disease: Stepping out of the Striatum*. Cells, 8(9), 1005.

Naud, R., Marcille, N., Clopath, C., & Gerstner, W. (2008). *Firing patterns in the adaptive exponential integrate-and-fire model*. Biological Cybernetics, 99(4), 335–347.

Okamoto, S., et al. (2020). *Overlapping Projections of Neighboring Direct and Indirect Pathway Neostriatal Neurons to Globus Pallidus External Segment*. iScience, 23(9), 101409.

## Project Context

This work was completed as an academic group project in computational neuroscience.

**Contributors**

- Amal Dev R
- Niranjan R
- Adithya Divakaran
