
module apb_slave #(
    parameter int ADDR_WIDTH = 32,
    parameter int DATA_WIDTH = 32,
    parameter int WAIT_CYCLES = 1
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

    // Four memory-mapped registers
    logic [DATA_WIDTH-1:0] registers [0:3];

    int unsigned wait_count;

    logic valid_addr;
    logic access;

    // APB access phase
    assign access = PSEL && PENABLE;

    // Valid addresses: 0x00, 0x04, 0x08, 0x0C
    always_comb begin
        valid_addr = (PADDR[ADDR_WIDTH-1:4] == '0) &&
                     (PADDR[3:2] <= 2'd3) &&
                     (PADDR[1:0] == 2'b00);
    end

    // APB read and response logic
    always_comb begin
        PRDATA  = '0;
        PREADY  = 1'b0;
        PSLVERR = 1'b0;

        if (access) begin

            // Wait-state control
            if (wait_count >= WAIT_CYCLES)
                PREADY = 1'b1;

            // Invalid address response
            if (PREADY && !valid_addr)
                PSLVERR = 1'b1;

            // Read data
            if (valid_addr && !PWRITE) begin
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

    // APB wait-state counter and register write logic
    always_ff @(posedge PCLK or negedge PRESETn) begin

        if (!PRESETn) begin
            wait_count <= 0;

            for (int i = 0; i < 4; i++)
                registers[i] <= '0;
        end

        else begin

            // Wait-state counter
            if (!access || PREADY)
                wait_count <= 0;
            else
                wait_count <= wait_count + 1;

            // Register write operation
            if (access && PREADY && PWRITE &&
                valid_addr) begin

                for (int i = 0; i < DATA_WIDTH/8; i++) begin
                    if (PSTRB[i]) begin
                        registers[PADDR[3:2]][i*8 +: 8]
                            <= PWDATA[i*8 +: 8];
                    end
                end
            end
        end
    end

    // PPROT is reserved for future protection checking.

endmodule
