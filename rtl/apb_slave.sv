
module apb_slave #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32,
    parameter WAIT_CYCLES = 1
)(
    input  logic                  PCLK,
    input  logic                  PRESETn,

    // APB control signals
    input  logic                  PSEL,
    input  logic                  PENABLE,
    input  logic                  PWRITE,

    // APB address and data
    input  logic [ADDR_WIDTH-1:0] PADDR,
    input  logic [DATA_WIDTH-1:0] PWDATA,
    input  logic [DATA_WIDTH/8-1:0] PSTRB,
    input logic [2:0] PPROT,

    // APB response signals
    output logic [DATA_WIDTH-1:0] PRDATA,
    output logic                  PREADY,
    output logic                  PSLVERR
);

    // Four 32-bit memory-mapped registers
    logic [DATA_WIDTH-1:0] registers [0:3];

    integer wait_count;
    integer i;

    // Address validation
    logic valid_addr;

    always_comb begin
        valid_addr = (PADDR[ADDR_WIDTH-1:4] == '0) &&
             (PADDR[1:0] == 2'b00);
    end

    // APB read data and response logic
    always_comb begin
        PRDATA = '0;
        PREADY = !(PSEL && PENABLE) ||
         (wait_count >= WAIT_CYCLES);
        PSLVERR = 1'b0;

        if (PSEL && PENABLE) begin
            if (valid_addr) begin
                case (PADDR[3:2])
                    2'b00: PRDATA = registers[0];
                    2'b01: PRDATA = registers[1];
                    2'b10: PRDATA = registers[2];
                    2'b11: PRDATA = registers[3];
                endcase
            end
            else if (PREADY) begin
                PSLVERR = 1'b1;
            end
        end
    end

    // APB write and wait-state logic
    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            wait_count <= 0;

            for (i = 0; i < 4; i = i + 1)
                registers[i] <= '0;
        end
        else begin

            if (PSEL && PENABLE) begin

                if (PREADY) begin
                    wait_count <= 0;

                    if (PWRITE && !PSLVERR && valid_addr) begin
                        for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin
                            if (PSTRB[i]) begin
                                registers[PADDR[3:2]][i*8 +: 8]
                                    <= PWDATA[i*8 +: 8];
                            end
                        end
                    end
                end
                else begin
                    wait_count <= wait_count + 1;
                end
            end
            else begin
                wait_count <= 0;
            end
        end
    end

endmodule
