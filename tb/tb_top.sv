
`timescale 1ns/1ps

module tb_top;

    import uvm_pkg::*;
    `include "uvm_macros.svh"

    logic PCLK;
    logic PRESETn;

    // APB interface
    apb_if apb_vif;

    // Connect clock and reset
    assign apb_vif.PCLK   = PCLK;
    assign apb_vif.PRESETn = PRESETn;

    // APB slave DUT
        apb_slave dut (
        .PCLK(PCLK),
        .PRESETn(PRESETn),
        .PSEL(apb_vif.PSEL),
        .PENABLE(apb_vif.PENABLE),
        .PWRITE(apb_vif.PWRITE),
        .PADDR(apb_vif.PADDR),
        .PWDATA(apb_vif.PWDATA),
        .PSTRB(apb_vif.PSTRB),
        .PPROT(apb_vif.PPROT),
        .PRDATA(apb_vif.PRDATA),
        .PREADY(apb_vif.PREADY),
        .PSLVERR(apb_vif.PSLVERR)
    );

    // ADD ASSERTION INSTANCE HERE
    apb_assertions assertions (
        .PCLK(PCLK),
        .PRESETn(PRESETn),
        .PSEL(apb_vif.PSEL),
        .PENABLE(apb_vif.PENABLE),
        .PREADY(apb_vif.PREADY),
        .PSLVERR(apb_vif.PSLVERR)
    );

    // Clock generation
    initial begin
        PCLK = 1'b0;
        forever #5 PCLK = ~PCLK;
    end

    // Reset generation
    initial begin
        PRESETn = 1'b0;
        repeat (5) @(posedge PCLK);
        @(negedge PCLK);
        PRESETn = 1'b1;
    end

    // Provide interface to UVM components
    initial begin
        uvm_config_db#(virtual apb_if)::set(
            null,
            "*",
            "vif",
            apb_vif
        );

        run_test("apb_test");
    end

endmodule
