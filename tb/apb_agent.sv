
`ifndef APB_AGENT_SV
`define APB_AGENT_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_agent extends uvm_agent;

    `uvm_component_utils(apb_agent)

    // UVM components
    uvm_sequencer #(apb_seq_item) sequencer;
    apb_driver driver;
    apb_monitor monitor;

    // Constructor
    function new(string name = "apb_agent",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Create sequencer
        sequencer = uvm_sequencer#(apb_seq_item)::
                    type_id::create("sequencer", this);

        // Create driver
        driver = apb_driver::type_id::
                 create("driver", this);

        // Create monitor
        monitor = apb_monitor::type_id::
                  create("monitor", this);

    endfunction

    // Connect phase
    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);

        driver.seq_item_port.connect(
            sequencer.seq_item_export
        );

    endfunction

endclass

`endif
