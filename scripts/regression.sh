
#!/bin/bash

# APB UVM Regression Script

echo "Starting APB UVM Regression..."

cd "$(dirname "$0")/.."

# Compile the testbench
vcs -full64 -sverilog -ntb_opts uvm \
-f scripts/filelist.f \
-top tb_top \
-debug_access+all \
-l compile.log

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

# Run multiple simulations
for seed in 1 2 3 4 5
do
    echo "Running simulation with seed $seed"

    ./simv +ntb_random_seed=$seed \
    +UVM_TESTNAME=apb_test \
    -l regression_$seed.log

    if [ $? -ne 0 ]; then
        echo "Simulation failed for seed $seed"
        exit 1
    fi
done

echo "Regression completed!"
