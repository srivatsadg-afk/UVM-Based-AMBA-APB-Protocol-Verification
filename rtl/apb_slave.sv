
module apb_slave #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32,
    parameter WAIT_CYCLES = 1
)(
    input  logic PCLK,
    input  logic PRESETn,

    // APB control signals
    input  logic PSEL,
    input  logic PENABLE,
    input  logic PWRITE,

    // APB address and data
    input  logic [ADDR_WIDTH-1:0] PADDR,
    input  logic [DATA_WIDTH-1:0] PWDATA,
    input  logic [DATA_WIDTH/8-1:0] PSTRB,
    input  logic [2:0] PPROT,

    // APB response signals
    output logic [DATA_WIDTH-1:0] PRDATA,
    output logic PREADY,
    output logic PSLVERR
);

    // Four 32-bit memory-mapped registers
    logic [DATA_WIDTH-1:0] registers [0:3];

    integer wait_count;
    integer byte_lane;
    integer reg_idx;

    logic valid_addr;
    logic access;

    // APB access phase detection
    always_comb begin
        access = PSEL && PENABLE;
    end

    // Address validation
    // Valid addresses: 0x00, 0x04, 0x08, 0x0C
    always_comb begin
        valid_addr = (PADDR[ADDR_WIDTH-1:2] <= 2'd3)
                     && (PADDR[1:0] == 2'b00);
    end

    // APB read and response logic
    always_comb begin
        PRDATA  = '0;
        PREADY  = 1'b0;
        PSLVERR = 1'b0;

        if (access) begin

            if (wait_count >= WAIT_CYCLES)
                PREADY = 1'b1;

            if (PREADY && !valid_addr)
                PSLVERR = 1'b1;

            if (valid_addr) begin
                case (PADDR[3:2])
                    2'b00: PRDATA = registers[0];
                    2'b01: PRDATA = registers[1];
                    2'b10: PRDATA = registers[2];
                    2'b11: PRDATA = registers[3];
                    default: PRDATA = '0;
                endcase
            end
        end
    end

    // APB write and wait-state logic
    always_ff @(posedge PCLK or negedge PRESETn) begin

        if (!PRESETn) begin
            wait_count <= 0;

            for (reg_idx = 0; reg_idx < 4; reg_idx = reg_idx + 1)
                registers[reg_idx] <= '0;
        end

        else begin

            // Wait-state counter
            if (!access || PREADY)
                wait_count <= 0;
            else
                wait_count <= wait_count + 1;

            // Register write operation
            if (access && PREADY && PWRITE &&
                valid_addr && !PSLVERR) begin

                for (byte_lane = 0;
                     byte_lane < DATA_WIDTH/8;
                     byte_lane = byte_lane + 1) begin

                    if (PSTRB[byte_lane]) begin
                        registers[PADDR[3:2]]
                            [byte_lane*8 +: 8]
                            <= PWDATA[byte_lane*8 +: 8];
                    end
                end
            end
        end
    end

    // PPROT is accepted as an APB4 input.
    // Access-control policy can be added separately.

endmodule
