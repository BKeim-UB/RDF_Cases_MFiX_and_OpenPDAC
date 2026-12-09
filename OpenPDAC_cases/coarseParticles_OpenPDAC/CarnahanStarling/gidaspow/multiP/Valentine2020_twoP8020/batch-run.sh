#!/bin/bash -l
#
#SBATCH --cluster=ub-hpc
#SBATCH --partition=general-compute
#SBATCH --qos=supporters
#SBATCH --time=24:00:00
#SBATCH --nodes=4
#SBATCH --ntasks-per-node=32
#SBATCH --mem=100000
#SBATCH --job-name="coarseCSGmultiP"
#SBATCH --output=log2.foamRun
#SBATCH --mail-user=bykeim@buffalo.edu
#SBATCH --mail-type=all



module load gcc/11.2.0
module load openmpi/4.1.1
module load trilinos/13.4.1
module load scotch/7.0.2


source /projects/academic/gav4/keim/OpenFOAM/OpenFOAM-13/etc/bashrc

export OMPI_MCA_pml="ob1"
export OMPI_MCA_btl="tcp,self"

#foamCleanCase
#blockMesh

#changeDictionary

#decomposePar
srun -n 128  foamRun -parallel


#./modifyPandT.sh
#echo "modified P and T"
#srun -n 32 foamRun -parallel 


reconstructPar -noLagrangian > log.reconstruct
#rm -rf processor*
