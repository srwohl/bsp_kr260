# Kria KR260 Board Support Package

## Status: scaffold only, not yet functional

This repo mirrors the structure of [fpgafw/mod/bsp/bsp_fmc1z7io](https://gitlab.desy.de/fpgafw/mod/bsp/bsp_fmc1z7io)
for the AMD/Xilinx Kria KR260 (K26 SOM, `xck26-sfvc784-2LV-c`).

**`tcl/bd_ps_cell.tcl` is a placeholder and will raise a Tcl error if sourced
as-is.** It needs a real Zynq UltraScale+ MPSoC (`zynq_ultra_ps_e`) block
design export from Vivado before this BSP will build. See the comment header
in that file for the exact steps (apply the Kria board preset in the IP
integrator GUI, then export the block design as Tcl).

## Repository structure

- `tcl/module.tcl` - fwk module entry point. Sets `board_part` for the Kria
  SOM and sources `bd_bsp.tcl` during `doOnCreate`.
- `tcl/bd_bsp.tcl` - top-level block-design assembly (creates the BD,
  sources the PS cell config, wraps it for synthesis).
- `tcl/bd_ps_cell.tcl` - PS + clocking IP configuration. **Placeholder.**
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
