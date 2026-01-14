#!/bin/bash
# ================================================================
# Script Name: run_sim.sh
# Engineer: Sarajwanth M
# Project: 4-bit ALU with Flags
# Description:
#   Automates simulation for Vivado/GTKWave on Linux/Mac
# ================================================================

# Create Vivado project and add sources
vivado -mode batch -source scripts/create_project.tcl

# Open waveform (optional, requires GUI)
# vivado -mode gui ./alu_project/alu_project.xpr
