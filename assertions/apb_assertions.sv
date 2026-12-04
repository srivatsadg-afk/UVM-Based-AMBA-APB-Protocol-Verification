module apb_assertions (
    input logic PCLK,
    input logic PRESETn,
    input logic PSEL,
    input logic PENABLE,
    input logic PREADY,
    input logic PSLVERR
);

    // APB access phase must follow setup phase
    property apb_setup_to_access;
        @(posedge PCLK)
        disable iff (!PRESETn)
        (PSEL && !PENABLE) |=> (PSEL && PENABLE);
    endproperty

    assert property (apb_setup_to_access)
        else $error("APB setup-to-access violation");

    // PREADY must be low when no transfer is selected
    property apb_idle_ready;
        @(posedge PCLK)
        disable iff (!PRESETn)
        (!PSEL) |-> (!PREADY);
    endproperty

    assert property (apb_idle_ready)
        else $error("PREADY should be low when PSEL is low");

endmodule
