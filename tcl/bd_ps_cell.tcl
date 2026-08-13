# --------------------------------------------------------------------------- #
# @brief: PS (Zynq UltraScale+ MPSoC) and clocking cell configuration.
#
# PLACEHOLDER - currently creates NO cells, so bd_kria260 comes up empty.
# This lets `make project` + `make gui` succeed so you can build the real
# PS by hand in the IP integrator, instead of erroring out before you ever
# reach the GUI.
#
# How to fill this in for real:
#   1. `make cfgFile=<yours> project` then `make cfgFile=<yours> gui` -
#      the bd_kria260 block design already exists (empty) in the opened
#      project's Sources tab.
#   2. Open bd_kria260, add a "Zynq UltraScale+ MPSoC" IP.
#   3. Click "Run Block Automation" and apply the board preset - module.tcl
#      already sets both board_part (SOM) and board_connections (carrier),
#      so this fills in correct MIO muxing, DDR controller, clocking, AND
#      carrier-side I/O (PMODs/RPi header/USB/etc), not just SOM-only
#      defaults. See AMD's own reference (shipped with Vivado 2024.2):
#      data/xhub/ced/XilinxCEDStore/ced/Xilinx/IPI/kria_starter_kit_design/run.tcl
#   4. Add/configure any additional clocking wizard or reset cells you need.
#   5. Validate + save the block design (Ctrl+S).
#   6. File > Export > Export Block Design... > Export as Tcl, and paste the
#      resulting `CONFIG.*` property lists and `create_bd_cell` calls in
#      here, following the structure below (see fpgafw/mod/bsp/bsp_fmc1z7io
#      tcl/bd_ps_cell.tcl for the equivalent Zynq-7000 pattern), replacing
#      the printWarning calls at the bottom of this file.
#   7. Re-run `make project` to confirm it rebuilds the same BD from Tcl.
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

::fwk::printWarning "bd_ps_cell.tcl is still a placeholder - bd_kria260 will be created EMPTY."
::fwk::printWarning "Add the PS by hand in the GUI (Tools > Create Block Design already done for you), then export it back into this file."
