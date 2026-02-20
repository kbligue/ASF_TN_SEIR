# ASF_TN_SEIR

Stochastic SEIR (Susceptible-Exposed-Infectious-Recovered) model on a transport network, applied to African Swine Fever (ASF).

## Overview

The model simulates disease spread across a network of discrete locations connected by a transport (migration) matrix. At each time step:

1. **Migration** -- individuals move between locations (sampled without replacement, preserving compartment composition).
2. **Infection** -- stochastic SEIR transitions within each location via binomial draws.

A detailed mathematical description is in `summary/model_summary.tex`.

## Project structure

```
.
├── main.jl                     # Entry point: run the full simulation
├── src/
│   ├── ASF_TN_SEIR.jl          # Module definition
│   ├── io.jl                   # I/O: read data, save results, plotting
│   ├── run_simulation.jl       # Main simulation loop
│   ├── perform_migration_step.jl
│   └── perform_infection_step.jl
├── scripts/
│   ├── generate_W_matrix.jl    # Generate the transport matrix W
│   └── generate_states_at_t0.jl # Generate initial SEIR states
├── data/                       # Input data (population, W matrix, initial states)
├── result/                     # Simulation output (CSV, plots)
└── summary/                    # LaTeX model summary
```

## Quick start

```bash
# 1. Generate initial conditions (only needed once)
julia scripts/generate_states_at_t0.jl

# 2. Run the simulation
julia main.jl
```

Results are saved to `result/` and a plot is generated.

## Dependencies

Julia 1.11+. All packages are declared in `Project.toml`; run `julia -e 'import Pkg; Pkg.activate("."); Pkg.instantiate()'` to install.
