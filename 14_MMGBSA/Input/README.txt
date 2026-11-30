MM/GBSA input
=============
gmx_MMPBSA was run directly on the production trajectories and
topologies, which are held in 13_Molecular_Dynamics:

    13_Molecular_Dynamics\Input\<system>_<R1|R2>\topol.top, *.ndx
    13_Molecular_Dynamics\Output\<system>_<R1|R2>\md_*.tpr, md_*.xtc

Each run used 2000 frames, receptor mask :1-150 and ligand mask :151,
with the generalised Born model and LCPO surface areas at 298.15 K.
No separate input deck was written, so this folder holds no files.
