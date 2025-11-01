#!/bin/sh
cd ${0%/*} || exit 1    # Run from this directory

# Source tutorial run functions
. $WM_PROJECT_DIR/bin/tools/RunFunctions

# Set application name
application=$(getApplication)

echo "=========================================="
echo "1D Argon RF Discharge Simulation"
echo "=========================================="
echo "Parameters:"
echo "  - Gas: Argon at 10 Pa, 300 K"
echo "  - Gap: 3.45 cm (345 cells @ 100 um)"
echo "  - RF: 100 V at 13.56 MHz"
echo "  - Timestep: 5 ps"
echo "  - Duration: 10 us (~135 RF periods)"
echo "=========================================="
echo ""

# Generate mesh
echo "Generating mesh..."
runApplication blockMesh

# Initialize particles and fields
echo "Initializing particles and fields..."
runApplication picInitialise

# Run simulation
echo "Running picFoam..."
runApplication $application

echo ""
echo "=========================================="
echo "Simulation complete!"
echo "=========================================="
