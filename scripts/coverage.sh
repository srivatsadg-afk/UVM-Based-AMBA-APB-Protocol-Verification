
#!/bin/bash

# APB UVM Coverage Script

echo "Starting APB coverage simulation..."

cd "$(dirname "$0")/.."

# Compile with coverage enabled
vcs -full64 -sverilog -ntb_opts uvm \
-f scripts/filelist.f \
-top tb_top \
-debug_access+all \
-cm line+cond+branch+tgl \
-l compile.log

if [ $? -ne 0 ]; then
    echo "Compilation failed!"
    exit 1
fi

# Run simulation and collect coverage
./simv +UVM_TESTNAME=apb_test \
-cm line+cond+branch+tgl \
-cm_dir coverage.vdb \
-l coverage.log

echo "Coverage simulation completed."
