#!/bin/bash

# -------------------- Recommended options --------------------
#SBATCH --mail-type=NONE
#SBATCH --export=ALL
#SBATCH --get-user-env
#SBATCH --requeue
#SBATCH --qos=normal

# -------------------- Customize as needed --------------------
#SBATCH --account=def-sponsor00
#SBATCH --qos=normal
#SBATCH --partition=gpu-node        # GPU partition, don't change this
#SBATCH --time=01:00:00             # max runtime (hh:mm:ss)
#SBATCH --gres=gpu:1                # Request 1 GPU
#SBATCH --mem=0                     # Request all node memory
#SBATCH --nodes=1                   # number of nodes requested
#SBATCH --ntasks-per-node=16
#SBATCH --cpus-per-task=4
#SBATCH --job-name=myjob            # your job name
#SBATCH --output=myjob_%j.out       # redirects stdout (%j = JobID)
#SBATCH --error=myjob_%j.err        # redirects stderror to capture error separately

echo "Job running on node(s): $SLURM_NODELIST"
echo "Allocated GPU(s): $CUDA_VISIBLE_DEVICES"
echo "Job started at: $(date)"

export OMP_NUM_THREADS=$SLURM_CPUS_PER_TASK
export OMP_PROC_BIND=close

module purge                              # clears all loaded modules 
module load GROMACS/2024.4-foss-2023b     # load all the modules you need
mpirun -np 1 gmx_mpi mdrun -s eq.tpr -v   # run your code

