# Kria KR260 Board Support Package

This repo mirrors the structure of [fpgafw/mod/bsp/bsp_fmc1z7io](https://gitlab.desy.de/fpgafw/mod/bsp/bsp_fmc1z7io)
for the AMD/Xilinx Kria KR260 (K26 SOM, `xck26-sfvc784-2LV-c`).

`tcl/bd_ps_cell.tcl` is AMD's own Kria KR260 starter-kit default design
(PS8 + AXI-BRAM scratch memory + AXI GPIO on the SOM240_1 PMOD1 connector +
reset + address map), exported as-is from Vivado's IP integrator - not a
placeholder. To add more PL peripherals (e.g. `module_a`) as AXI-mapped
slaves, bump `axi_smc`'s `CONFIG.NUM_MI`, connect a new `M0x_AXI`, and add
an `assign_bd_address` entry - see the TODO in `bd_bsp.tcl`.

## Repository structure

- `tcl/module.tcl` - fwk module entry point. Sets `board_part` (SOM) and
  `board_connections` (KR260 carrier) and sources `bd_bsp.tcl` during
  `doOnCreate`.
- `tcl/bd_bsp.tcl` - sources `bd_ps_cell.tcl` to build the block design,
  then wraps it for synthesis.
- `tcl/bd_ps_cell.tcl` - the exported PS8 + peripherals block design.
- `doc/board_files/` - drop Kria board-definition files here only if they
  are not already installed alongside your Vivado install.
- `src/fw/hdl`, `src/fw/cstr` - reserved for BSP wrapper VHDL / constraints,
  following the `bsp_fmc1z7io` convention, once needed.

## Usage

Add as a submodule of a project's `src/hw/`, then in that project's
`tcl/project.tcl`:

```tcl
addModule [dict create InstanceName BSP File "${::fwk::SrcPath}/bsp_kria260/tcl/module.tcl"]
```
