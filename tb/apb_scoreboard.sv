
`ifndef APB_SCOREBOARD_SV
`define APB_SCOREBOARD_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_scoreboard extends uvm_scoreboard;

    `uvm_component_utils(apb_scoreboard)

    // Analysis implementation
    uvm_analysis_imp #(apb_seq_item, apb_scoreboard) analysis_export;

    // Reference memory: four 32-bit registers
    bit [31:0] expected_mem [0:3];

    // Constructor
    function new(string name = "apb_scoreboard",
                 uvm_component parent = null);
        super.new(name, parent);

        analysis_export = new("analysis_export", this);

        foreach (expected_mem[i])
            expected_mem[i] = '0;
    endfunction

    // Receive monitored transactions
    function void write(apb_seq_item tr);

        int index;

        if (tr.addr[31:4] != 0 || tr.addr[1:0] != 0) begin
            if (tr.slverr)
                `uvm_info("APB_SCOREBOARD",
                          "Invalid address correctly reported",
                          UVM_MEDIUM)
            else
                `uvm_error("APB_SCOREBOARD",
                           "Expected PSLVERR for invalid address")
            return;
        end

        index = tr.addr[3:2];

        if (tr.slverr) begin
            `uvm_error("APB_SCOREBOARD",
                       "Unexpected slave error for valid address")
            return;
        end

        if (tr.write) begin

            for (int i = 0; i < 4; i++) begin
                if (tr.strb[i])
                    expected_mem[index][i*8 +: 8] =
                        tr.wdata[i*8 +: 8];
            end

            `uvm_info("APB_SCOREBOARD",
                      "Write transaction recorded",
                      UVM_MEDIUM)

        end
        else begin

            if (tr.rdata === expected_mem[index]) begin
                `uvm_info("APB_SCOREBOARD",
                          "Read data matched expected value",
                          UVM_MEDIUM)
            end
            else begin
                `uvm_error("APB_SCOREBOARD",
                           $sformatf(
                               "Mismatch at address %h: Expected %h, Got %h",
                               tr.addr,
                               expected_mem[index],
                               tr.rdata
                           ))
            end

        end

    endfunction

endclass

`endif
