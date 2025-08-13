## KR260 Constraints (Template)
## Notes:
##  - 'clk' is assumed to be driven by a PS-generated fabric clock via a Clocking Wizard or directly from the Zynq MPSoC FCLK.
##  - If you wire a discrete external clock or sensor IO to the carrier, update PACKAGE_PIN and IOSTANDARD accordingly.
##  - Many KR260 users route camera over MIPI CSI; this demo uses a simple parallel interface for simulation/bring-up.
##  - Replace TODO_* pins with your carrier board pinout if using external IO.

## Clock (internal PL clock pinless - leave unconstrained for PS FCLK). If using an external clock, uncomment and set pin:
# set_property PACKAGE_PIN TODO_CLK [get_ports clk]
# set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -name pl_clk -period 10.000 [get_ports clk]

## Reset (active-low). If connected to external pin on a header, set PACKAGE_PIN:
# set_property PACKAGE_PIN TODO_RST [get_ports rstn]
# set_property IOSTANDARD LVCMOS33 [get_ports rstn]
set_property PULLUP true [get_ports rstn]

## Parallel sensor demo interface (map to carrier IO if used)
# set_property PACKAGE_PIN TODO_PCLK [get_ports pixel_clk]
# set_property IOSTANDARD LVCMOS33 [get_ports pixel_clk]
# set_property PACKAGE_PIN TODO_D0   [get_ports {p_data[0]}]
# ...
# set_property PACKAGE_PIN TODO_D11  [get_ports {p_data[11]}]
# set_property IOSTANDARD LVCMOS33 [get_ports {p_data[*]}]
# set_property PACKAGE_PIN TODO_HS [get_ports hsync]
# set_property PACKAGE_PIN TODO_VS [get_ports vsync]
# set_property IOSTANDARD LVCMOS33 [get_ports {hsync vsync}]

## AXIS is internal to PL; no external pins.
