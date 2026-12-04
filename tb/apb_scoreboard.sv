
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

        // Check transfer completion
        if (tr.ready !== 1'b1) begin
            `uvm_error("APB_SCOREBOARD",
                       "Transaction received without PREADY")
            return;
        end

        // Check address validity
        if (tr.addr[31:4] != 0 ||
            tr.addr[1:0] != 2'b00) begin

            if (tr.slverr === 1'b1) begin
                `uvm_info("APB_SCOREBOARD",
                          "Invalid address correctly reported PSLVERR",
                          UVM_MEDIUM)
            end
            else begin
                `uvm_error("APB_SCOREBOARD",
                           "Expected PSLVERR for invalid address")
            end

            return;
        end

        index = tr.addr[3:2];

        // Check unexpected error
        if (tr.slverr === 1'b1) begin
            `uvm_error("APB_SCOREBOARD",
                       "Unexpected PSLVERR for valid address")
            return;
        end

        // Write transaction
        if (tr.write) begin

            for (int i = 0; i < 4; i++) begin

                if (tr.strb[i]) begin
                    expected_mem[index][i*8 +: 8] =
                        tr.wdata[i*8 +: 8];
                end

            end

            `uvm_info("APB_SCOREBOARD",
                      $sformatf(
                      "WRITE PASS: ADDR=0x%08h DATA=0x%08h STRB=0x%h",
                      tr.addr, tr.wdata, tr.strb),
                      UVM_MEDIUM)

        end

        // Read transaction
        else begin

            if (tr.rdata === expected_mem[index]) begin

                `uvm_info("APB_SCOREBOARD",
                          $sformatf(
                          "READ PASS: ADDR=0x%08h DATA=0x%08h",
                          tr.addr, tr.rdata),
                          UVM_MEDIUM)

            end
            else begin

                `uvm_error("APB_SCOREBOARD",
                           $sformatf(
                           "READ MISMATCH: ADDR=0x%08h EXPECTED=0x%08h ACTUAL=0x%08h",
                           tr.addr,
                           expected_mem[index],
                           tr.rdata))

            end

        end

    endfunction

endclass

`endif
