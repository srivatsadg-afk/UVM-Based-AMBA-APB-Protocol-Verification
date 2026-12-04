
`ifndef APB_DRIVER_SV
`define APB_DRIVER_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_driver extends uvm_driver #(apb_seq_item);

    `uvm_component_utils(apb_driver)

    // Virtual APB interface
    virtual apb_if vif;

    // Constructor
    function new(string name = "apb_driver",
                 uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Get virtual interface
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual apb_if)::get(
            this, "", "vif", vif)) begin

            `uvm_fatal("APB_DRIVER",
                       "Virtual interface not found")
        end
    endfunction

    // Driver execution
    task run_phase(uvm_phase phase);

        apb_seq_item req;

        // Initialize APB signals
        vif.PSEL    <= 1'b0;
        vif.PENABLE <= 1'b0;
        vif.PWRITE  <= 1'b0;
        vif.PADDR   <= '0;
        vif.PWDATA  <= '0;
        vif.PSTRB   <= '0;
        vif.PPROT   <= '0;

        // Wait for reset release
        wait (vif.PRESETn === 1'b1);

        forever begin

            seq_item_port.get_next_item(req);

            drive_transfer(req);

            seq_item_port.item_done();

        end

    endtask

    // APB transfer task
    task drive_transfer(apb_seq_item tr);

        bit completed;

        completed = 1'b0;

        // Initialize response fields
        tr.rdata  = '0;
        tr.ready  = 1'b0;
        tr.slverr = 1'b0;

        // Wait for reset release
        wait (vif.PRESETn === 1'b1);

        // Setup phase
        @(negedge vif.PCLK);

        vif.PSEL    <= 1'b1;
        vif.PENABLE <= 1'b0;
        vif.PWRITE  <= tr.write;
        vif.PADDR   <= tr.addr;
        vif.PWDATA  <= tr.wdata;
        vif.PSTRB   <= tr.strb;
        vif.PPROT   <= tr.prot;

        // Access phase
        @(negedge vif.PCLK);

        vif.PENABLE <= 1'b1;

        // Wait for APB transfer completion
        while (!completed) begin

            @(posedge vif.PCLK);

            if (vif.PRESETn !== 1'b1) begin
                tr.ready = 1'b0;
                break;
            end

            if (vif.PREADY === 1'b1) begin

                tr.rdata  = vif.PRDATA;
                tr.ready  = vif.PREADY;
                tr.slverr = vif.PSLVERR;

                completed = 1'b1;

            end
        end

        // Return bus to idle
        @(negedge vif.PCLK);

        vif.PSEL    <= 1'b0;
        vif.PENABLE <= 1'b0;
        vif.PWRITE  <= 1'b0;
        vif.PADDR   <= '0;
        vif.PWDATA  <= '0;
        vif.PSTRB   <= '0;
        vif.PPROT   <= '0;

    endtask

endclass

`endif
