
interface apb_if #(
    parameter ADDR_WIDTH = 32,
    parameter DATA_WIDTH = 32
);

    // Clock and reset
    logic PCLK;
    logic PRESETn;

    // APB control signals
    logic PSEL;
    logic PENABLE;
    logic PWRITE;

    // APB address and data
    logic [ADDR_WIDTH-1:0] PADDR;
    logic [DATA_WIDTH-1:0] PWDATA;
    logic [DATA_WIDTH/8-1:0] PSTRB;
    logic [2:0] PPROT;

    // APB response signals
    logic [DATA_WIDTH-1:0] PRDATA;
    logic PREADY;
    logic PSLVERR;

endinterface
