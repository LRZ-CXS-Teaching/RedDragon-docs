#!/bin/bash

# -------------------- Recommended options --------------------
#SBATCH --mail-type=NONE
#SBATCH --export=ALL
#SBATCH --get-user-env
#SBATCH --requeue

# -------------------- Customize as needed --------------------
#SBATCH --account=def-sponsor00
#SBATCH --qos=normal
#SBATCH --partition=node            # or "node-small"
#SBATCH --time=01:00:00             # max runtime (hh:mm:ss)
#SBATCH --nodes=1                   # number of nodes requested
#SBATCH --ntasks-per-node=16
#SBATCH --cpus-per-task=4
#SBATCH --job-name=myjob            # your job name
#SBATCH --output=myjob_%j.out       # redirects stdout (%j = JobID)
#SBATCH --error=myjob_%j.err        # redirects stderror to capture error separately

# -------------------- Program to be run --------------------

echo "Job running on node(s): $SLURM_NODELIST"
echo "Job started at: $(date)"

export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK
export OMP_PROC_BIND=close

module purge                              # clears all loaded modules 
module load GROMACS/2024.4-foss-2023b     # load all the modules you need
mpirun -np 1 gmx_mpi mdrun -s eq.tpr -v   # run your code
