# --------------------------------------------------------------------------- #
# @brief: Module Tcl for the Kria KR260 Board Support Package (BSP).
#
# Notes:
#   - Mirrors the structure of fpgafw/mod/bsp/bsp_fmc1z7io.
#   - tcl/bd_ps_cell.tcl is AMD's own Kria KR260 starter-kit default design
#     (PS8 + BRAM scratch memory + AXI GPIO + reset + address map), exported
#     from Vivado's IP integrator - not a placeholder.
# --------------------------------------------------------------------------- #

setName "bsp_kria260"                     ; # Name of the module

# --- Default configuration parameters (used as fallback if not specified in module declaration). ---
setConfig CFG_FPGA_DEVICE "xck26"          ; # K26 SOM device.
setConfig CFG_FPGA_PACKAGE "sfvc784"       ; # Package.
setConfig CFG_FPGA_SPEED_GRADE "2LV"       ; # Speed grade.
# There is no single combined "SOM+carrier" board_part for Kria. Vivado
# models the SOM as the project's board_part, and the carrier is attached
# separately via `board_connections`, matched by connector name. Confirmed
# against AMD's own reference design (shipped with Vivado 2024.2):
#   data/xhub/ced/XilinxCEDStore/ced/Xilinx/IPI/kria_starter_kit_design/run.tcl
setConfig CFG_BOARD_PART       "xilinx.com:kr260_som:part0:1.1"
setConfig CFG_BOARD_CONNECTIONS \
  "som240_1_connector xilinx.com:kr260_carrier:som240_1_connector:* som240_2_connector xilinx.com:kr260_carrier:som240_2_connector:*"
setConfig CFG_TOOL_VERSION "2024.2"        ; # Vivado version target.

proc doOnInit {} {
  variable Config
  variable TclPath

  addConfigAsHdl pkg_bsp_config

  # Design top. Not the block-design wrapper itself: bsp_kria260_top wraps it
  # and adapts its flat AXI4-Lite ports into the record types the DesyRDL
  # register file expects. The wrapper (named "<design_name>_wrapper" by
  # make_wrapper, deterministically) is instantiated inside it.
  setTop "bsp_kria260_top"

  if { $::fwk::ToolType == "vivado"} {
    # Point Vivado at the board files bundled in this module (only needed if
    # the Kria board files are not already installed system-wide alongside
    # Vivado, e.g. under a "board_files" tree fetched from Xilinx/AMD).
    set_param board.repoPaths [list [file normalize $TclPath/../doc/board_files] ]
  }

  if { $::fwk::ToolType == "vivado"} {
    # fan_en_b is a bare port (not board-interface-connected), so it needs
    # a manual pin/IOSTANDARD constraint - see the file's header for why.
    addSource [dict create File "${::fwk::SrcPath}/bsp_kria260/src/fw/cstr/default.xdc" Type xdc]
  }

  # Design top (bsp_kria260_top.vhd). Library "" resolves to defaultlib, the
  # same library the block-design wrapper is added to by bd_bsp.tcl and the
  # same one the app module uses, so "work" spans all of them.
  addSource [dict create File "${::fwk::SrcPath}/bsp_kria260/src/fw/hdl/*.vhd" Type vhdl Library ""]

  # TODO: addAddressSpace for a bsp_kria260_reg.rdl once the BSP itself needs
  # registers. The application's map is attached from tcl/project.tcl.
}

proc doOnCreate {} {
  switch $::fwk::ToolType {
    vivado {
      variable Config
      variable TclPath

      set CurrentPart "[getConfig CFG_FPGA_DEVICE]-[getConfig CFG_FPGA_PACKAGE]-[getConfig CFG_FPGA_SPEED_GRADE]-c"
      set_property part            $CurrentPart [current_project]
      set_property target_language VHDL         [current_project]
      set_property default_lib     defaultlib   [current_project]

      # Board part gives you the Kria SOM's PS pinout/DDR/etc for free -
      # no hand-written physical XDC needed for PS-side pins. board_connections
      # additionally attaches the carrier board's I/O (PMODs/RPi header/USB/
      # etc) so "Apply Board Preset" on the PS sees the full SOM+carrier combo.
      set_property board_part        [getConfig CFG_BOARD_PART]        [current_project]
      set_property board_connections [getConfig CFG_BOARD_CONNECTIONS] [current_project]

      if { [getConfig CFG_TOOL_VERSION] == "2024.2" } {
        source -notrace ./bd_bsp.tcl
      } else {
        ::fwk::printWarning "This BSP has only been tested with Vivado 2024.2."
      }
    }
    default {
      ::fwk::printWarning "This module only supports the Vivado (ToolType) flow"
    }
  }
}
