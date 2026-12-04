
`ifndef APB_SEQUENCE_SV
`define APB_SEQUENCE_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_sequence extends uvm_sequence #(apb_seq_item);

    `uvm_object_utils(apb_sequence)

    // Constructor
    function new(string name = "apb_sequence");
        super.new(name);
    endfunction

    // Main sequence body
    virtual task body();

        apb_seq_item req;

        `uvm_info("APB_SEQUENCE", "Starting APB sequence", UVM_MEDIUM)

        repeat (10) begin

            req = apb_seq_item::type_id::create("req");

            start_item(req);

            if (!req.randomize()) begin
                `uvm_fatal("APB_SEQUENCE", "Transaction randomization failed")
            end

            finish_item(req);

        end

        `uvm_info("APB_SEQUENCE", "APB sequence completed", UVM_MEDIUM)

    endtask

endclass

`endif
