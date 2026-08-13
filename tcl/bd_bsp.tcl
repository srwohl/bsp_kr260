# --------------------------------------------------------------------------- #
# @brief: Top-level block-design assembly for the Kria KR260 BSP.
#
# Sourced from module.tcl::doOnCreate after `board_part` has been set, so
# `create_bd_cell`/board-preset lookups resolve against the Kria SOM board
# files.
# --------------------------------------------------------------------------- #

variable Config

set design_name "bd_kria260"
create_bd_design $design_name
current_bd_design $design_name

# Adds and configures the PS (zynq_ultra_ps_e) and any board-level clocking
# cells. See that file's header for how to (re)generate its contents.
source -notrace ./bd_ps_cell.tcl

# TODO: instantiate/connect an AXI interconnect from the PS's M_AXI_HPM0_FPD
# (or similar) master port here once child modules need to be attached as
# memory-mapped AXI peripherals.

regenerate_bd_layout
validate_bd_design
save_bd_design

make_wrapper -files [get_files $design_name.bd] -top
add_files -norecurse \
  [file join [file dirname [get_files $design_name.bd]] hdl ${design_name}_wrapper.vhd]
