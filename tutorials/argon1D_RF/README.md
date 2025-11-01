# 1D Argon RF Discharge Simulation

## Overview

This case demonstrates a one-dimensional capacitively coupled plasma (CCP) discharge in argon gas, driven by a radio frequency (RF) voltage at the industrial standard frequency of 13.56 MHz.

## Physical Parameters

### Geometry
- **Configuration**: 1D parallel plate
- **Interelectrode distance**: 3.45 cm (0.0345 m)
- **Cell size**: 100 μm (345 cells)
- **Electrode configuration**:
  - Cathode (powered electrode) at x = 0
  - Anode (grounded electrode) at x = 3.45 cm

### Gas Properties
- **Species**: Argon (Ar)
- **Pressure**: 10 Pa (~0.075 Torr)
- **Temperature**: 300 K
- **Number density**: ~2.41 × 10^18 m^-3 (calculated from ideal gas law)

### Electrical Parameters
- **RF Voltage**: 100 V (amplitude)
- **RF Frequency**: 13.56 MHz (industrial standard)
- **RF Period**: ~73.75 ns
- **Circuit parameters**:
  - Resistance R = 50 Ω
  - Capacitance C = 1 nF
  - Inductance L = 1 μH

### Plasma Species
- **Electrons (e)**:
  - Initial density: 1 × 10^14 m^-3
  - Initial temperature: ~1 eV
- **Argon ions (Ar+)**:
  - Initial density: 1 × 10^14 m^-3
  - Initial temperature: ~0.03 eV (300 K)

## Collision Processes

### Electron-Neutral Collisions
1. **Elastic scattering**: e + Ar → e + Ar
   - Cross section: 5 × 10^-20 m^2

2. **Ionization**: e + Ar → e + e + Ar+
   - Cross section: 3.44 × 10^-20 m^2
   - Threshold energy: 15.76 eV

### Ion-Neutral Collisions
1. **Elastic scattering**: Ar+ + Ar → Ar+ + Ar
   - Cross section: 4.3 × 10^-19 m^2

2. **Charge exchange**: Ar+ + Ar → Ar + Ar+
   - Cross section: 4.3 × 10^-19 m^2
   - Threshold: 0 eV

## Numerical Parameters

### Time Integration
- **Timestep**: 5 ps (5 × 10^-12 s)
- **Steps per RF period**: ~14,750
- **Total simulation time**: 10 μs (~135 RF periods)
- **Write interval**: 10 ns (every ~0.14 RF periods)

### Spatial Discretization
- **Total cells**: 345 in discharge direction
- **Cell size**: 100 μm
- **Debye length**: ~0.3 mm at n_e = 10^15 m^-3, T_e = 2 eV
- **Resolution**: ~3 cells per Debye length

### Particle Parameters
- **Particles per parcel**: 1 × 10^6 real particles
- **Particle pusher**: Boris (non-relativistic)
- **Maxwell solver**: Electrostatic (Poisson equation)

## Running the Simulation

### Quick Start
```bash
./run.sh
```

### Manual Execution
```bash
# Generate mesh
blockMesh

# Initialize particles and fields
picInitialise

# Run simulation
picFoam
```

### Cleaning the Case
```bash
# Remove generated files
./Allclean  # if available

# Or manually:
rm -rf 0/ [1-9]* processor* log.* postProcessing/ constant/polyMesh/
```

## Expected Results

### Discharge Development
1. **Breakdown phase** (~0-1 μs): Plasma density increases through ionization
2. **Transition phase** (~1-5 μs): Discharge structure develops
3. **Steady state** (~5-10 μs): Quasi-steady oscillations at RF frequency

### Key Observables
- **Electron density**: Expected to reach ~10^15 - 10^16 m^-3
- **Plasma potential**: Self-bias development on powered electrode
- **Sheath structure**: Formation of thin sheaths near electrodes
- **Electric field**: Strong fields in sheaths, weak in bulk plasma

### Files and Diagnostics
- **Time directories** (e.g., 1e-08, 2e-08, ...): Field and particle data
- **log.picFoam**: Solver output with diagnostics
- **Diagnostic output**: Temperature, composition, kinetic energy

## Post-Processing

### Viewing Results in ParaView
```bash
# Create ParaView files
paraFoam -builtin

# Or for remote visualization
paraFoam -builtin -nativeReader
```

### Key Fields to Visualize
- `phiE`: Electric potential (V)
- `E`: Electric field (V/m)
- `rhoCharge`: Charge density (C/m^3)
- `rhoN`: Total number density (m^-3)
- `jE`: Current density (A/m^2)

## Physical Insights

### RF Discharge Characteristics
At 10 Pa and 13.56 MHz:
- **Discharge mode**: Capacitive (α-mode expected)
- **Skin depth**: Large (uniform absorption)
- **Electron heating**: Primarily ohmic and stochastic
- **Ion transit time**: ~100-200 μs >> RF period (ions respond to time-averaged fields)

### Typical Plasma Parameters
- **Electron temperature**: 2-5 eV
- **Ion temperature**: ~0.1 eV
- **Plasma density**: 10^15 - 10^16 m^-3
- **Debye length**: 0.1 - 1 mm
- **Plasma frequency**: 0.3 - 3 GHz

## Notes and Warnings

1. **Computational cost**: This simulation uses very small timesteps (5 ps) to resolve the RF cycle. For a 10 μs simulation, this requires 2 million timesteps. Consider:
   - Running on multiple cores if available
   - Reducing simulation time for initial tests
   - Increasing timestep slightly if stable (up to ~10 ps)

2. **Convergence**: The discharge may take 50-100 RF periods to reach quasi-steady state. Monitor the diagnostic output in `log.picFoam`.

3. **Particle statistics**: With 10^6 particles per parcel and initial density of 10^14 m^-3, you'll have limited statistics initially. As the plasma density increases through ionization, statistics will improve.

4. **Cross sections**: The cross sections used here are simplified (fixed values). For more accurate results, consider using energy-dependent cross sections via lookup tables.

## References

1. Lieberman, M. A., & Lichtenberg, A. J. (2005). *Principles of Plasma Discharges and Materials Processing*. Wiley-Interscience.

2. Chabert, P., & Braithwaite, N. (2011). *Physics of Radio-Frequency Plasmas*. Cambridge University Press.

3. Birdsall, C. K., & Langdon, A. B. (2004). *Plasma Physics via Computer Simulation*. CRC Press.

## Contact and Support

For questions about picFoam, please refer to the main documentation and examples in the `tutorials/` directory.
