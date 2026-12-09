#!/bin/bash -l
#
#SBATCH --cluster=ub-hpc
#SBATCH --partition=general-compute
#SBATCH --qos=general-compute
#SBATCH --time=12:00:00
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=32
#SBATCH --mem=100000
#SBATCH --job-name="ValenSingleP"
#SBATCH --output=log2.foamRun
#SBATCH --mail-user=bykeim@buffalo.edu
#SBATCH --mail-type=all


module load gcc/11.2.0
module load openmpi/4.1.1


export LD_LIBRARY_PATH=/cvmfs/soft.ccr.buffalo.edu/versions/2023.01/easybuild/modules/avx512/Compiler/gcc/11.2.0/openmpi/4.1.1/lib:$LD_LIBRARY_PATH
#export OMPI_MCA_plm=slurm

srun -n 32 ../mfix-24.2.3/mfixsolver_dmp -f di1.mfx NODESI=16 NODESJ=2 NODESK=1








#module load gcc/11.2.0
#module load openmpi/4.1.1
#module load trilinos/13.4.1
#module load scotch/7.0.2

#foamCleanCase
#blockMesh

#changeDictionary

#decomposePar
#srun -n 32 foamRun -parallel


#./modifyPandT.sh
#echo "modified P and T"
#srun -n 32 foamRun -parallel 


#reconstructPar -noLagrangian > log.reconstruct
#rm -rf processor*
