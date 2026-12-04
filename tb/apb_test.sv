
`ifndef APB_TEST_SV
`define APB_TEST_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_test extends uvm_test;

    `uvm_component_utils(apb_test)

    apb_env env;

    // Constructor
    function new(string name = "apb_test",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        // Configure APB agent as active
        uvm_config_db#(uvm_active_passive_enum)::set(
            this, "env.agent", "is_active", UVM_ACTIVE
        );

        // Create environment
        env = apb_env::type_id::create("env", this);

    endfunction

    // Run phase
    task run_phase(uvm_phase phase);

        apb_sequence seq;

        phase.raise_objection(this);

        seq = apb_sequence::type_id::create("seq");

        // Start APB sequence
        seq.start(env.agent.sequencer);

        phase.drop_objection(this);

    endtask

endclass

`endif
