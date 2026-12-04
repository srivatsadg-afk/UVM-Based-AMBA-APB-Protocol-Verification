
`ifndef APB_MONITOR_SV
`define APB_MONITOR_SV

import uvm_pkg::*;
`include "uvm_macros.svh"

class apb_monitor extends uvm_monitor;

    `uvm_component_utils(apb_monitor)

    // Virtual APB interface
    virtual apb_if vif;

    // Analysis port
    uvm_analysis_port #(apb_seq_item) ap;

    // Constructor
    function new(string name = "apb_monitor",
                 uvm_component parent = null);
        super.new(name, parent);
        ap = new("ap", this);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);

        if (!uvm_config_db#(virtual apb_if)::get(
            this, "", "vif", vif)) begin

            `uvm_fatal("APB_MONITOR",
                       "Virtual interface not found")
        end
    endfunction

    // Monitor execution
    task run_phase(uvm_phase phase);

        apb_seq_item tr;

        forever begin

            @(posedge vif.PCLK);

            // Capture completed APB transfers
            if (vif.PRESETn === 1'b1 &&
                vif.PSEL    === 1'b1 &&
                vif.PENABLE === 1'b1 &&
                vif.PREADY  === 1'b1) begin

                tr = apb_seq_item::type_id::create("tr");

                tr.addr   = vif.PADDR;
                tr.write  = vif.PWRITE;
                tr.wdata  = vif.PWDATA;
                tr.strb   = vif.PSTRB;
                tr.prot   = vif.PPROT;

                tr.rdata  = vif.PRDATA;
                tr.ready  = vif.PREADY;
                tr.slverr = vif.PSLVERR;

                ap.write(tr);

                `uvm_info("APB_MONITOR",
                          $sformatf(
                          "APB transfer captured: ADDR=0x%08h WRITE=%0b RDATA=0x%08h PSLVERR=%0b",
                          tr.addr, tr.write, tr.rdata, tr.slverr),
                          UVM_MEDIUM)

            end

        end

    endtask

endclass

`endif
