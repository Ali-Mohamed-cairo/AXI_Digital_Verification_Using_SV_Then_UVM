`ifndef AXI_SEQ_ITEM_SVH
`define AXI_SEQ_ITEM_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

class AXI_Seq_Item extends uvm_sequence_item;
	
    //Inputs
	rand bit          ARESETn ;
	rand logic [15:0] AWADDR  ;
	rand logic [7:0]  AWLEN   ;
	rand logic [2:0]  AWSIZE  ;
	rand logic        AWVALID ;
	rand logic [31:0] WDATA   ;
	     logic        WLAST   ;
	rand logic        WVALID  ;
	rand logic        BREADY  ;
	rand logic [15:0] ARADDR  ;
	rand logic [7:0]  ARLEN   ;
	rand logic [2:0]  ARSIZE  ;
	rand logic        ARVALID ;
	rand logic        RREADY  ;
	
	//Outputs
	logic        AWREADY ;
	logic        WREADY  ;
	logic [1:0]  BRESP   ;
	logic        BVALID  ;
	logic        ARREADY ;
	logic [31:0] RDATA   ;
	logic [1:0]  RRESP   ;
	logic        RLAST   ;
	logic        RVALID  ;
	
	`uvm_object_utils_begin(AXI_Seq_Item)
	`uvm_field_int(ARESETn     , UVM_DEFAULT)
	`uvm_field_int(AWADDR      , UVM_DEFAULT)
	`uvm_field_int(AWLEN       , UVM_DEFAULT)
	`uvm_field_int(AWSIZE      , UVM_DEFAULT)
	`uvm_field_int(AWVALID     , UVM_DEFAULT)
	`uvm_field_int(WDATA       , UVM_DEFAULT)
	`uvm_field_int(WLAST       , UVM_DEFAULT)
	`uvm_field_int(WVALID      , UVM_DEFAULT)
	`uvm_field_int(BREADY      , UVM_DEFAULT)
	`uvm_field_int(ARADDR      , UVM_DEFAULT)
	`uvm_field_int(ARLEN       , UVM_DEFAULT)
	`uvm_field_int(ARSIZE      , UVM_DEFAULT)
	`uvm_field_int(ARVALID     , UVM_DEFAULT)
	`uvm_field_int(RREADY      , UVM_DEFAULT)
	`uvm_field_int(AWREADY     , UVM_DEFAULT)
	`uvm_field_int(WREADY      , UVM_DEFAULT)
	`uvm_field_int(BRESP       , UVM_DEFAULT)
	`uvm_field_int(BVALID      , UVM_DEFAULT)
	`uvm_field_int(ARREADY     , UVM_DEFAULT)
	`uvm_field_int(RDATA       , UVM_DEFAULT)
	`uvm_field_int(RRESP       , UVM_DEFAULT)
	`uvm_field_int(RLAST       , UVM_DEFAULT)
	`uvm_field_int(RVALID      , UVM_DEFAULT)
	`uvm_object_utils_end

	constraint cons{
		soft ARESETn dist {0 :/ 1, 1 :/ 99};
		AWADDR dist {[0:1023] :/ 95, [1024:5000] :/ 5};
		ARADDR dist {[0:1023] :/ 95, [1024:5000] :/ 5};
		AWLEN   inside {[1:5]};
		ARLEN   inside {[1:5]};
		AWSIZE == 2;
		ARSIZE == 2;
		AWVALID dist {0 :/ 50, 1 :/ 50};
		AWVALID != ARVALID;
		WVALID dist {0 :/ 30, 1 :/ 70};
		RREADY dist {0 :/ 20, 1 :/ 80};
	}
	
    function new(string name = "AXI_Seq_Item");
	    super.new(name);
	endfunction
endclass

`endif