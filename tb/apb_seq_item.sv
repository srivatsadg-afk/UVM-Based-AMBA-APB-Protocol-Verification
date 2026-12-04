`ifndef APB_SEQ_ITEM_SV
`define APB_SEQ_ITEM_SV

class apb_seq_item extends uvm_sequence_item;

    // APB transaction fields
    rand bit [31:0] addr;
    rand bit [31:0] wdata;
    rand bit [3:0]  strb;
    rand bit        write;

    bit [31:0] rdata;
    bit        ready;
    bit        slverr;

    // UVM factory registration
    `uvm_object_utils_begin(apb_seq_item)
        `uvm_field_int(addr,   UVM_ALL_ON)
        `uvm_field_int(wdata,  UVM_ALL_ON)
        `uvm_field_int(strb,   UVM_ALL_ON)
        `uvm_field_int(write,  UVM_ALL_ON)
        `uvm_field_int(rdata,  UVM_ALL_ON)
        `uvm_field_int(ready,  UVM_ALL_ON)
        `uvm_field_int(slverr, UVM_ALL_ON)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "apb_seq_item");
        super.new(name);
    endfunction

    // Address alignment constraint
    constraint addr_align {
        addr[1:0] == 2'b00;
    }

    // Strobe constraint
    constraint valid_strb {
        strb inside {[4'b0001:4'b1111]};
    }

endclass

`endif
