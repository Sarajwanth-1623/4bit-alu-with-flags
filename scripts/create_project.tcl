# ================================================================
# Script Name: create_project.tcl
# Engineer: Sarajwanth M
# Project: 4-bit ALU with Flags
# Tool: Xilinx Vivado 2023.x
# Description:
#   Automates Vivado project creation, adds RTL and testbench,
#   sets top module, and launches simulation.
# ================================================================

# Create a new Vivado project
create_project alu_project ./alu_project -part xc7a35tcpg236-1

# Add source RTL file
add_files ../src/rtl/alu.v

# Add testbench file
add_files -fileset sim_1 ../src/tb/tb_alu.v

# Set top module for simulation
set_property top tb_alu [get_filesets sim_1]

# Launch behavioral simulation
launch_simulation
