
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

    // Testbench drives APB request signals
    // DUT drives APB response signals
    modport DUT (
        input  PCLK, PRESETn,
        input  PSEL, PENABLE, PWRITE,
        input  PADDR, PWDATA, PSTRB, PPROT,
        output PRDATA, PREADY, PSLVERR
    );

    // UVM driver drives request signals
    // UVM monitor observes all signals
    modport TB (
        input  PCLK, PRESETn,
        output PSEL, PENABLE, PWRITE,
        output PADDR, PWDATA, PSTRB, PPROT,
        input  PRDATA, PREADY, PSLVERR
    );

endinterface
