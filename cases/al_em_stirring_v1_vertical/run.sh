#!/bin/bash
set -e
cd "$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

rm -rf processor* 0.0* 0.1* 0.2* 0.3* 0.4* 0.5* case*.vtu case*.pvtu O2E-*.out
cp 0/alpha.melt.orig 0/alpha.melt

setFields
decomposePar -force
mpirun -n 2 mhdInterFoam -parallel : -n 2 ElmerSolver_mpi case.sif 2>&1 | tee log.run
