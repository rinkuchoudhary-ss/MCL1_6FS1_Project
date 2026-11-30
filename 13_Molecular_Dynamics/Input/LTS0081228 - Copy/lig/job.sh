
#!/bin/bash

set -euo pipefail

# GROMACS 2024.3 GPU environment
source /usr/local/gromacs-2024.3/bin/GMXRC

# GPU/CPU settings for your RTX A1000 (4 GB VRAM)
MPI_RANKS=1
OMP_THREADS=20

echo "======================================"
echo " GROMACS 2024.3 GPU Molecular Dynamics"
echo "======================================"

echo "Checking GROMACS..."
gmx --version | grep -E "GROMACS version|GPU support"

# -------------------------------
# NVT EQUILIBRATION
# -------------------------------

echo ""
echo "Starting NVT equilibration..."

gmx grompp \
    -f nvt.mdp \
    -c em.gro \
    -r em.gro \
    -p topol.top \
    -n index.ndx \
    -o nvt.tpr \
    -maxwarn 2

gmx mdrun \
    -v \
    -deffnm nvt \
    -nb gpu \
    -pme gpu \
    -ntmpi "$MPI_RANKS" \
    -ntomp "$OMP_THREADS" \
    -pin off

echo "NVT completed."

# -------------------------------
# NPT EQUILIBRATION
# -------------------------------

echo ""
echo "Starting NPT equilibration..."

gmx grompp \
    -f npt.mdp \
    -c nvt.gro \
    -t nvt.cpt \
    -r nvt.gro \
    -p topol.top \
    -n index.ndx \
    -o npt.tpr \
    -maxwarn 2

gmx mdrun \
    -v \
    -deffnm npt \
    -nb gpu \
    -pme gpu \
    -ntmpi "$MPI_RANKS" \
    -ntomp "$OMP_THREADS" \
    -pin off

echo "NPT completed."

# -------------------------------
# PRODUCTION MD
# -------------------------------

echo ""
echo "Starting production MD..."

gmx grompp \
    -f md.mdp \
    -c npt.gro \
    -t npt.cpt \
    -p topol.top \
    -n index.ndx \
    -o md_LTS0081228.tpr \
    -maxwarn 2

gmx mdrun \
    -v \
    -deffnm md_LTS0081228 \
    -nb gpu \
    -pme gpu \
    -ntmpi "$MPI_RANKS" \
    -ntomp "$OMP_THREADS" \
    -pin off

echo ""
echo "======================================"
echo " All MD stages completed successfully"
echo "======================================"
