# RedDragon documentation (Login IP: 138.246.239.176)

- [RedDragon documentation (Login IP: 138.246.239.176)](#reddragon-documentation-login-ip-138246239176)
  - [1. Registration](#1-registration)
  - [2. Login to RedDragon](#2-login-to-reddragon)
    - [2.1 SSH](#21-ssh)
    - [2.2 JupyterLab, RStudio, Virtual Desktop (noVNC)](#22-jupyterlab-rstudio-virtual-desktop-novnc)
    - [2.3 Native JupyterHub](#23-native-jupyterhub)
  - [3. Cluster specifications](#3-cluster-specifications)
  - [4. Work on RedDragon](#4-work-on-reddragon)
    - [4.1 Software stack and modules](#41-software-stack-and-modules)
    - [4.2 Submitting jobs via Slurm](#42-submitting-jobs-via-slurm)
    - [4.3 Storage and mounts](#43-storage-and-mounts)

RedDragon is a small Slurm cluster running on the GCS DevCloud partition of the Leibniz-Rechenzentrum (LRZ) Compute Cloud.
It's mainly used for teaching activities of LRZ.

Contacts: <ferdinand.jamitzky@lrz.de>, <matteo.foglieni@lrz.de> and <prasanth.ganta@lrz.de>


<br>
<br>




## 1. Registration

You might ask for access to RedDragon:

- if you are enlisted for an LRZ course that will have hands-on session on it (but it's already done automatically behind the scenes)
- if you are a Professor or Researcher at the TUM/LMU, and you need a playground environment.

If approved, you will receive credentials for login. Self registration is not possible.


<br>
<br>


## 2. Login to RedDragon

Once your account is active, you can login to Reddragon via one of the following options:

<br>

### 2.1 SSH

Open the terminal on your laptop (or use PuTTY with suited options) and run:

```bash
$ ssh <USERNAME>@138.246.239.176
	<USERNAME>@138.246.239.176's password:			# type your password here and press Enter
```

<br>


### 2.2 JupyterLab, RStudio, Virtual Desktop (noVNC)

We provide an Open OnDemand (OOD) installation for graphycal and interactive usage.
In a browser of your choice, go to <https://ood.red-dragon.gcs-devcloud.hpc.lrz.de> ; then:

1. Login to OOD using your username and password
2. Click on **Remote Desktop Container** or **Jupyter Notebook**
3. (OPTIONAL) adjust the resource required on your needs (num nodes, memory per node, timeout, partition)
   1. (OPTIONAL) only for JupyterLab: select `miniforge3/25.9.1` (should be the default) and choose the Conda environment (paste one of the listed paths)
4. **Launch** and wait
5. When ready, or **Connect to Jupyter**

NOTE: if something goes wrong, you can click on the **Session ID** number and check in the `output.log` file what went wrong


We provide some screenshots to show you an example of how to run a Jupyter instance in the file [./ood-jupyter-session.md](./ood-jupyter-session.md).


<br>


### 2.3 Native JupyterHub

The cluster provides also a native JupyterHub installation, accessible at <https://jupyter.red-dragon.gcs-devcloud.hpc.lrz.de>.
Packages can be preventively installed by admins via `pip` on this kernel.

<br>
<br>




## 3. Cluster specifications

The number of nodes, their size and their partitions on RedDragon are not fixed: the cluster can be enlarged or shrinked on request (but below
few dozens of nodes as max threshold).

As an overview:

| Partition  | VCPUS | RAM    | \#nodes |
|------------|-------|--------|--------|
| node       | 80    | 990 GB | 4      |
| node-small | 8     | 99 GB  | 4      |
| gpu-node   | 20    | 368 GB | 2      |

Regarding hardware, RedDragon consists of Intel Xeon Silver 4316 ("Ice Lake") CPUs and NVIDIA Tesla V100 PCIe 16GB GPUs.
More details in the [hardware-specs.md](./hardware-specs.md) file.

<br>
<br>





## 4. Work on RedDragon

### 4.1 Software stack and modules

RedDragon offers many scientific applications out-of-the-box for its users, via 3 sources:

1. [EESSI](<https://www.eessi.io/>) (European Environment for Scientific Software Installations), located at `/cvmfs/software.eessi.io`
2. local [Spack](<https://spack.io/>) installation, located at `/custom_software_rocky/spack`
3. custom conda envs, located at `/custom_software/miniforge3/envs`

<br>


The software provided via EESSI and Spack can be used in the Terminal via the following Lmod commands (we'll consider `GROMACS` as a software example)

``` bash
# List loaded modules
module list

# List all available modules
module avail
# Search for a module
module avail GROMACS
module spider GROMACS

# Load and use a module
module load GROMACS
gmx_mpi -h					# you can now use gromacs binary

# Unload a module
module unload GROMACS

# Show module file content
module show GROMACS
```

To load the conda environments, you have to run:

```bash
# run once in your terminal session
module load miniforge3/25.9.1;
source activate base

# now you can list the available conda environment,
# load the one you prefer and use its software
conda env list			# biophy, pyrefresher, julia, ...
conda activate biophy
which gmx				# /custom_software_rocky/miniforge3/envs/biophy/bin.AVX2_256/gmx
```


<br>



### 4.2 Submitting jobs via Slurm

To get an interactive allocation, use `srun` as follows:

``` bash
# for CPU-only nodes
srun --partition=node-small --ntasks=1 --cpus-per-task=8 --mem=10G --time=02:00:00 --pty bash

# for GPU nodes
srun --partition=gpu-node --gres=gpu:1 --ntasks=1  --time=00:30:00 --pty bash
nvidia-smi
```


We also provide some sample Slurm scripts in the `./sbatch-examples` directory:

- [cpu-sbatch.sh](./sbatch-examples/cpu-sbatch.sh) for CPU-only jobs
- [GPU-sbatch.sh](./sbatch-examples/GPU-sbatch.sh) for a GPU job

To submit a jobs via such a script:

```bash
sbatch cpu-sbatch.sh
```

<br>




### 4.3 Storage and mounts

Regarding the filesystem:

```bash
[admin@login1 ~]$ df -h | sort -hrk2 | grep -v tmpfs
#Filesystem                           Size  Used Avail Use% Mounted on
172.22.1.128:/home                    500G   14G  487G   3% /home
10.195.10.250:/custom_software_rocky  299G  185G  115G  62% /custom_software_rocky
172.22.1.128:/scratch                 100G  745M  100G   1% /scratch
172.22.1.128:/project                 100G  745M  100G   1% /project
```

1. Each user has his private home directory at `/home/<USERNAME>`
   * **PLEASE limit your total data to a maximum of 20 GB!**
   * there are no limits enfoced, but this helps in fair-sharing of resources

2. `/project` and `/scratch` are "fake-simile" to the ones used in real HPC systems; you can ignore them if you don't need them

3. `/custom_software_rocky` is the location of conda envs, spack and OOD; managed by admins, not for users

NOTE: **NO BACKUP IS PERFORMED ON REDLION => SAVE YOUR FILES LOCALLY** (if you care about them).

