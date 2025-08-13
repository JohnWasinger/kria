# build_kr260_proj.tcl - creates a Vivado project for Kria KR260 (K26 SOM)
# Usage (Vivado Tcl shell):
#   vivado -mode batch -source build_kr260_proj.tcl

set project_name "kria_vision_demo_kr260"
set proj_dir [file normalize "./kr260_vivado_proj"]
set src_dir  [file normalize "../src"]
set cons_dir [file normalize "../constraints"]

# Try to use the KRIA K26 board part if available; else fall back to the device part.
set board_part "xilinx.com:kria_k26:part0:1.2"
set device_part "xck26-sfvc784-2LV-c"

if {[catch {set parts [get_board_parts $board_part]}]} {
  puts "WARNING: Board part $board_part not installed; falling back to -part $device_part"
  create_project $project_name $proj_dir -part $device_part -force
} else {
  create_project $project_name $proj_dir -part $device_part -force
  # If the board part exists, set it; Vivado still requires a device part.
  set_property board_part $board_part [current_project]
}

# Add sources
add_files -norecurse [glob -nocomplain "$src_dir/*.vhd"]
# Set top
set_property top top [current_fileset]

# Add constraints
add_files -fileset constrs_1 [glob -nocomplain "$cons_dir/kr260_pins.xdc"]

# Synthesis & Implementation
launch_runs synth_1 -jobs 8
wait_on_run synth_1

# Optionally: launch impl and generate bitstream
# launch_runs impl_1 -to_step write_bitstream -jobs 8
# wait_on_run impl_1

puts "Project created at: $proj_dir"
