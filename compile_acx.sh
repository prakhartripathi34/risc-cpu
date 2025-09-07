#!/bin/bash
# compile_acx.sh - Compile and run VHDL project with GHDL + GTKWave

# Stop on first error
set -e

# Clean old files
ghdl --clean
ghdl --remove

echo "=== Analyzing VHDL source files ==="
ghdl -a alu.vhd
ghdl -a controlunit.vhd
ghdl -a decoder.vhd
ghdl -a pcunit.vhd
ghdl -a ram.vhd
ghdl -a registerfile.vhd
ghdl -a cpu.vhd

# Top-level entity (your design under test)
TOP=cpu

echo "=== Elaborating $TOP ==="
ghdl -e $TOP

echo "=== Running simulation for $TOP ==="
ghdl -r $TOP --wave=wave.ghw --stop-time=2us

echo "=== Opening GTKWave ==="
gtkwave wave.ghw
