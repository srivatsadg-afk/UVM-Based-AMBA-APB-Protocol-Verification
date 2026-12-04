`timescale 1ns/1ps

module apb_slave_tb;

    parameter ADDR_WIDTH = 32;
    parameter DATA_WIDTH = 32;

    logic PCLK;
    logic PRESETn;
    logic PSEL;
    logic PENABLE;
    logic PWRITE;

    logic [ADDR_WIDTH-1:0] PADDR;
    logic [DATA_WIDTH-1:0] PWDATA;
    logic [DATA_WIDTH/8-1:0] PSTRB;
    logic [2:0] PPROT;

    logic [DATA_WIDTH-1:0] PRDATA;
    logic PREADY;
    logic PSLVERR;

    // DUT instantiation
    apb_slave dut (
        .PCLK(PCLK),
        .PRESETn(PRESETn),
        .PSEL(PSEL),
        .PENABLE(PENABLE),
        .PWRITE(PWRITE),
        .PADDR(PADDR),
        .PWDATA(PWDATA),
        .PSTRB(PSTRB),
        .PPROT(PPROT),
        .PRDATA(PRDATA),
        .PREADY(PREADY),
        .PSLVERR(PSLVERR)
    );

    // Clock generation
    initial begin
        PCLK = 0;
        forever #5 PCLK = ~PCLK;
    end

    // APB write task
    task automatic apb_write(
        input logic [31:0] addr,
        input logic [31:0] data
    );
        @(negedge PCLK);
        PSEL = 1;
        PENABLE = 0;
        PWRITE = 1;
        PADDR = addr;
        PWDATA = data;
        PSTRB = 4'b1111;

        @(negedge PCLK);
        PENABLE = 1;

        wait(PREADY);

        @(negedge PCLK);
        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;
    endtask

    // APB read task
    task automatic apb_read(
        input logic [31:0] addr,
        input logic [31:0] expected
    );
        @(negedge PCLK);
        PSEL = 1;
        PENABLE = 0;
        PWRITE = 0;
        PADDR = addr;
        PSTRB = 0;

        @(negedge PCLK);
        PENABLE = 1;

        wait(PREADY);

        if (PRDATA === expected && !PSLVERR)
            $display("PASS: Read address %h data %h", addr, PRDATA);
        else
            $display("FAIL: Read address %h expected %h got %h",
                     addr, expected, PRDATA);

        @(negedge PCLK);
        PSEL = 0;
        PENABLE = 0;
    endtask

    // Test sequence
    initial begin

        PSEL = 0;
        PENABLE = 0;
        PWRITE = 0;
        PADDR = 0;
        PWDATA = 0;
        PSTRB = 0;
        PPROT = 3'b000;

        // Reset
        PRESETn = 0;
        repeat (3) @(negedge PCLK);
        PRESETn = 1;

        $display("Starting APB Slave Verification");

        // Write tests
        apb_write(32'h00000000, 32'h12345678);
        apb_write(32'h00000004, 32'hAABBCCDD);
        apb_write(32'h00000008, 32'hDEADBEEF);
        apb_write(32'h0000000C, 32'h87654321);

        // Read tests
        apb_read(32'h00000000, 32'h12345678);
        apb_read(32'h00000004, 32'hAABBCCDD);
        apb_read(32'h00000008, 32'hDEADBEEF);
        apb_read(32'h0000000C, 32'h87654321);

        $display("APB Verification Tests Completed");

        #20;
        $finish;
    end

endmodule
