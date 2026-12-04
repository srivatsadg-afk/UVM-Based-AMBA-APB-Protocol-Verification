
module apb_assertions (
    input logic PCLK,
    input logic PRESETn,
    input logic PSEL,
    input logic PENABLE,
    input logic PREADY,
    input logic PSLVERR
);

    // APB setup phase must be followed by access phase
    property apb_setup_to_access;
        @(posedge PCLK)
        disable iff (!PRESETn)
        (PSEL && !PENABLE) |=> (PSEL && PENABLE);
    endproperty

    assert property (apb_setup_to_access)
        else $error("APB setup-to-access violation");

    // PENABLE must be low when PSEL is low
    property apb_enable_requires_select;
        @(posedge PCLK)
        disable iff (!PRESETn)
        !PSEL |-> !PENABLE;
    endproperty

    assert property (apb_enable_requires_select)
        else $error("PENABLE asserted while PSEL is low");

    // PREADY must be low when no transfer is selected
    property apb_idle_ready;
        @(posedge PCLK)
        disable iff (!PRESETn)
        !PSEL |-> !PREADY;
    endproperty

    assert property (apb_idle_ready)
        else $error("PREADY should be low when PSEL is low");

    // PSLVERR must only be asserted during a completed transfer
    property apb_error_on_completion;
        @(posedge PCLK)
        disable iff (!PRESETn)
        PSLVERR |-> (PSEL && PENABLE && PREADY);
    endproperty

    assert property (apb_error_on_completion)
        else $error("PSLVERR asserted outside completed transfer");

endmodule
