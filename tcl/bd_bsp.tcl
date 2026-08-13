# --------------------------------------------------------------------------- #
# @brief: Top-level block-design assembly for the Kria KR260 BSP.
#
# Sourced from module.tcl::doOnCreate after `board_part`/`board_connections`
# have been set, so board-preset lookups in bd_ps_cell.tcl resolve against
# the real Kria SOM + KR260 carrier.
# --------------------------------------------------------------------------- #

variable Config

# Builds, validates, and saves the block design itself (PS8 + BRAM scratch
# memory + AXI GPIO + reset + address map). Creates a BD named
# "kria_starter_kit" - see that file's header for provenance.
source -notrace ./bd_ps_cell.tcl

set design_name "kria_starter_kit"

# TODO: once module_a (or other PL peripherals) need to be memory-mapped,
# bump axi_smc's CONFIG.NUM_MI in bd_ps_cell.tcl, connect a new M0x_AXI to
# the peripheral, and add an assign_bd_address entry for it - same pattern
# already used there for axi_bram_ctrl_0 and axi_gpio_0.

make_wrapper -files [get_files $design_name.bd] -top
add_files -norecurse \
  [file join [file dirname [get_files $design_name.bd]] hdl ${design_name}_wrapper.vhd]
