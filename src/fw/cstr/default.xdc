# Copied from AMD's Kria KR260 starter-kit CED reference (shipped with
# Vivado 2024.2):
# data/xhub/ced/XilinxCEDStore/ced/Xilinx/IPI/kria_starter_kit_design/xdc/default.xdc
#
# fan_en_b (from bd_ps_cell.tcl's xlslice_0) is a bare top-level port, not
# wired through a board interface, so it isn't auto-assigned by the
# board_part/board_connections flow like the AXI GPIO port is. Without
# this, write_bitstream fails DRC (NSTD-1/UCIO-1: unconstrained port).

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

#Fan Speed Enable
set_property PACKAGE_PIN A12 [get_ports {fan_en_b[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {fan_en_b[0]}]
set_property SLEW SLOW [get_ports {fan_en_b[0]}]
set_property DRIVE 4 [get_ports {fan_en_b[0]}]
