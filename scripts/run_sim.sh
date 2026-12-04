#!/bin/bash

# APB UVM Simulation Script

echo "Starting APB UVM Simulation..."

# Move to project root
cd "$(dirname "$0")/.." || exit 1

# Compile using Synopsys VCS
vcs -full64 -sverilog -ntb_opts uvm \
-f scripts/filelist.f \
-top tb_top \
-debug_access+all \
-l compile.log

# Check compilation result
if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

echo "Compilation successful!"

# Run simulation
./simv +UVM_TESTNAME=apb_test -l simulation.log

# Check simulation result
if [ $? -ne 0 ]; then
    echo "Simulation failed!"
    exit 1
fi

echo "Simulation completed successfully!"
