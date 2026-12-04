
#!/bin/bash

# Clean APB UVM simulation files

echo "Cleaning simulation files..."

rm -rf simv simv.daidir csrc
rm -f compile.log simulation.log
rm -f ucli.key *.vcd *.vpd *.fsdb

echo "Cleanup completed."
