
`ifndef APB_SEQ_ITEM_SV
`define APB_SEQ_ITEM_SV

class apb_seq_item extends uvm_sequence_item;

    // APB transaction fields
    rand bit [31:0] addr;
    rand bit [31:0] wdata;
    rand bit [3:0]  strb;
    rand bit [2:0]  prot;
    rand bit        write;

    // APB response fields
    bit [31:0] rdata;
    bit        ready;
    bit        slverr;

    // UVM factory registration
    `uvm_object_utils_begin(apb_seq_item)
        `uvm_field_int(addr,   UVM_ALL_ON)
        `uvm_field_int(wdata,  UVM_ALL_ON)
        `uvm_field_int(strb,   UVM_ALL_ON)
        `uvm_field_int(prot,   UVM_ALL_ON)
        `uvm_field_int(write,  UVM_ALL_ON)
        `uvm_field_int(rdata,  UVM_ALL_ON)
        `uvm_field_int(ready,  UVM_ALL_ON)
        `uvm_field_int(slverr, UVM_ALL_ON)
    `uvm_object_utils_end

    // Constructor
    function new(string name = "apb_seq_item");
        super.new(name);
    endfunction

    // Four-register address map: 0x00, 0x04, 0x08, 0x0C
    constraint addr_align {
        addr inside {32'h00000000,
                     32'h00000004,
                     32'h00000008,
                     32'h0000000C};
    }

    // Allow all byte-strobe combinations
    constraint valid_strb {
        strb inside {[4'b0000:4'b1111]};
    }

endclass

`endif
