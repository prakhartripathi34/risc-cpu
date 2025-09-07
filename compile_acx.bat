@echo off
REM compile_acx.bat - Compile and run VHDL project with GHDL + GTKWave

echo === Cleaning old files ===
ghdl --clean
ghdl --remove

echo === Analyzing VHDL source files ===
ghdl -a alu.vhd
ghdl -a controlunit.vhd
ghdl -a decoder.vhd
ghdl -a pcunit.vhd
ghdl -a ram.vhd
ghdl -a registerfile.vhd
ghdl -a cpu.vhd

set TOP=cpu

echo === Elaborating %TOP% ===
ghdl -e %TOP%

echo === Running simulation for %TOP% ===
ghdl -r %TOP% --wave=wave.ghw --stop-time=2us

echo === Opening GTKWave ===
gtkwave wave.ghw
