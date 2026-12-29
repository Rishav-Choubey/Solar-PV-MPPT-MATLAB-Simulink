# Solar PV Maximum Power Point Tracking (MPPT)

### DC-DC Boost Converter | Perturb & Observe Algorithm | MATLAB/Simulink

![MATLAB](https://img.shields.io/badge/MATLAB-Simulation-orange)
![Simulink](https://img.shields.io/badge/Simulink-System%20Modelling-blue)
![Domain](https://img.shields.io/badge/Domain-Power%20Electronics-green)
![Energy Gain](https://img.shields.io/badge/Energy%20Gain-3.04%25-brightgreen)

## 1. Project Overview

This project presents the design, modelling and simulation of a Solar Photovoltaic (PV) Maximum Power Point Tracking (MPPT) system using MATLAB/Simulink.

A Perturb and Observe (P&O) control algorithm is implemented with a DC-DC boost converter to improve solar energy extraction under varying irradiance conditions.

The project compares an adaptive MPPT-controlled system with a conventional fixed-duty system under identical operating conditions.

## 2. Key Engineering Results

| Performance Parameter | Result |
|---|---:|
| Energy extracted with MPPT | 1443.84 J |
| Energy extracted without MPPT | 1401.25 J |
| Additional energy extracted | 42.60 J |
| Relative energy improvement | 3.04% |
| Estimated MPPT tracking efficiency | 97.27% |
| Simulation duration | 15 seconds |

The results demonstrate improved PV-side energy extraction for the tested irradiance profile.

## 3. Engineering Problem

Solar PV output characteristics vary with solar irradiance and temperature. A fixed operating point may prevent the photovoltaic system from extracting the maximum available power.

This project investigates adaptive duty-cycle control as a solution to improve energy extraction under changing sunlight conditions.

## 4. Project Objectives

- Model solar PV characteristics.
- Implement a DC-DC boost converter.
- Develop a Perturb and Observe MPPT controller.
- Analyse system response under changing irradiance.
- Compare MPPT and fixed-duty operation.
- Evaluate power and energy performance using simulation data.

## 5. System Architecture

### System With MPPT

![MPPT Circuit](Circuit_With_MPPT.png)

### System Without MPPT

![Without MPPT Circuit](Circuit_Without_MPPT.png)

## 6. MPPT Control Algorithm

The Perturb and Observe algorithm continuously monitors PV voltage and current to calculate instantaneous power.

The controller adjusts the converter duty cycle based on changes in power, allowing the PV system to operate near its maximum power point.

The adaptive controller is compared against a fixed duty ratio of 0.30.

## 7. Simulation Parameters

| Parameter | Value |
|---|---|
| Control algorithm | Perturb and Observe |
| Converter topology | DC-DC Boost Converter |
| Load resistance | 6 ohms |
| Temperature | 25°C |
| Fixed duty ratio | 0.30 |
| Simulation time | 15 seconds |
| Irradiance profile | 1000 → 600 → 800 W/m² |

## 8. Simulation Results

### Power Performance Comparison

![Power Comparison](Power_Comparison.png)

### Energy Performance Comparison

![Energy Comparison](Energy_Comparison.png)

### Irradiance-wise Energy Analysis

| Irradiance | Without MPPT | With MPPT |
|---|---:|---:|
| 1000 W/m² | 612.44 J | 626.88 J |
| 600 W/m² | 301.04 J | 334.00 J |
| 800 W/m² | 487.77 J | 482.96 J |
| Total | 1401.25 J | 1443.84 J |

The largest energy improvement was observed at 600 W/m².

During the final irradiance interval, the fixed-duty system extracted slightly more energy because of the MPPT controller's recovery time. This highlights the importance of transient response in control system design.

## 9. Technical Skills Applied

- MATLAB Programming
- Simulink System Modelling
- Simscape Electrical
- Power Electronics
- DC-DC Power Conversion
- Feedback Control Algorithms
- Solar PV System Modelling
- Transient Response Analysis
- Engineering Data Analysis
- Technical Documentation

## 10. Repository Contents

| File | Description |
|---|---|
| solar_mppt_boost.slx | MPPT-controlled Simulink model |
| solar_without_mppt.slx | Fixed-duty reference model |
| boost_basics.m | Boost converter analysis |
| solar_curve.m | Solar PV characteristic analysis |
| solar_irradiance.m | Solar irradiance modelling |
| MPPT_Results.mat | MPPT simulation data |
| Without_MPPT_Results.mat | Fixed-duty simulation data |
| Final_Performance_Results.mat | Comparative performance results |
| Power_Comparison.png | Power comparison graph |
| Energy_Comparison.png | Energy comparison graph |
| Circuit_With_MPPT.png | MPPT system architecture |
| Circuit_Without_MPPT.png | Fixed-duty system architecture |

## 11. How to Run the Project

### Software Requirements

- MATLAB R2026b
- Simulink
- Simscape
- Simscape Electrical

### Execution Steps

1. Download or clone this repository.
2. Open MATLAB and navigate to the project folder.
3. Open solar_mppt_boost.slx.
4. Run the simulation for 15 seconds.
5. Open solar_without_mppt.slx.
6. Run the reference simulation for 15 seconds.
7. Compare the recorded power and energy results.

The archived simulation results are included in the repository.

## 12. Industrial Relevance

The engineering concepts demonstrated in this project are relevant to:

- Solar power generation systems
- Renewable energy integration
- Industrial DC-DC power conversion
- Solar inverter input stages
- Energy optimisation systems
- Power electronic converter design
- Electrical system modelling and validation

## 13. Limitations and Future Scope

- Hardware implementation and experimental validation.
- Comparison with Incremental Conductance MPPT.
- Partial shading and temperature variation analysis.
- Converter switching and power loss modelling.
- Controller parameter optimisation.
- Battery storage and grid-connected system integration.

This project is a simulation-based engineering study. The reported tracking efficiency is an estimate of PV-side tracking performance, not the overall converter efficiency.

A fresh Simulink reproduction and hardware validation remain future work.

## 14. Technical Project Report

[View Detailed Technical Report](Rishav_Choubey_Solar_MPPT_Report.pdf)

## 15. References

1. T. Esram and P. L. Chapman, Comparison of Photovoltaic Array Maximum Power Point Tracking Techniques, IEEE Transactions on Energy Conversion, 2007.

2. N. Femia et al., Optimization of Perturb and Observe Maximum Power Point Tracking Method, IEEE Transactions on Power Electronics, 2005.

## 16. Author

**Rishav Raj Choubey**

Electrical and Electronics Engineering Undergraduate

Technical Interests: Power Electronics, Control Systems, Renewable Energy and Embedded Systems.

---

*Individual Engineering Project | December 2026*
