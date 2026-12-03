# RedDragon Hardware specs

CPU: [Intel Xeon Silver 4316 ("Ice Lake")](https://www.intel.com/content/www/us/en/products/sku/215270/intel-xeon-silver-4316-processor-30m-cache-2-30-ghz/specifications.html)
  - `20` physical cores, `40` logical cores (via HyperThreading)
  - `2.30 GHz` Processor Base Frequency
  - `3.40 GHz` Max Turbo Frequency
  - cache L1i, L1d, L2, L3 dimension: `32 kB`, `32 kB`, `1 MB`, `30 MB`

<br>


GPU: [NVIDIA Tesla V100 PCIe 16GB](https://images.nvidia.com/content/tesla/pdf/Tesla-V100-PCIe-Product-Brief.pdf)
  - `80` Streaming Multiprocessors (SMs)
  - `640` Tensor Cores (`8` per SM)
  - `320` Texture Mapping Units (TMUs) (`4` per SM)
  - `5120` Shading Units or CUDA cores (`64` per SM)
  - cache L1, L2 dimension: `128 KB`, `6 MB`
  - `16GB` VRAM size
  - up to `897.0 GB/s` Graphics Memory Bandwidth
  - `1.245 GHz`  Graphics Base Clock
  - `1.380 GHz` Graphics Max Dynamic Clock
