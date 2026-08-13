# --------------------------------------------------------------------------- #
# @brief: PS (Zynq UltraScale+ MPSoC) and clocking cell configuration.
#
# PLACEHOLDER - do not use as-is.
#
# How to fill this in for real:
#   1. Open Vivado, create/open this project (board_part already resolves
#      to the Kria KR260 SOM via module.tcl::doOnCreate).
#   2. Create a block design, add a "Zynq UltraScale+ MPSoC" IP.
#   3. Click "Run Block Automation" and apply the board preset - this fills
#      in correct MIO muxing, DDR controller, and default clocking for the
#      real K26 SOM instead of guessed values.
#   4. Add/configure any additional clocking wizard or reset cells you need.
#   5. File > Export > Export Block Design... > Export as Tcl, and paste the
#      resulting `CONFIG.*` property lists and `create_bd_cell` calls in
#      here, following the structure below (see fpgafw/mod/bsp/bsp_fmc1z7io
#      tcl/bd_ps_cell.tcl for the equivalent Zynq-7000 pattern).
# --------------------------------------------------------------------------- #

variable Config

# set ps_config \
#   [list \
#      CONFIG.PSU__... {...} \
#      ...
#     ]
#
# set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:* zynq_ultra_ps_e_0]
# set_property -dict $ps_config $ps
# apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e \
#   -config {apply_board_preset "1"} [get_bd_cells zynq_ultra_ps_e_0]

error "bd_ps_cell.tcl is a placeholder - export a real PS configuration from Vivado before building."
