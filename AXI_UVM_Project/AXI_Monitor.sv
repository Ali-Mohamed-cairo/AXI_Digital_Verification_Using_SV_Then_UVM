`ifndef ALU_MONITOR_SVH
`define ALU_MONITOR_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Monitor extends uvm_monitor;

	`uvm_component_utils(AXI_Monitor)

    virtual AXI_Interface AXI_vif;
	uvm_analysis_port #(AXI_Seq_Item) a_p;
	
    function new(string name = "AXI_Monitor", uvm_component parent = null);
	    super.new(name, parent);
		a_p = new("a_p", this);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		`uvm_info(get_type_name(), "AXI monitor build phase start", UVM_LOW);
		if(!uvm_config_db #(virtual AXI_Interface)::get(this, "*", "AXI_vif", AXI_vif))
			`uvm_fatal(get_type_name(), "get failed");
	endfunction
	
	task run_phase(uvm_phase phase);
		`uvm_info(get_type_name(), "AXI entered run-phase", UVM_LOW);
		forever begin
			AXI_Seq_Item AXI_Transaction = AXI_Seq_Item::type_id::create("AXI_Seq_Item");
			@(AXI_vif.TEST_cp);
			//Inputs
			AXI_Transaction.ARESETn = AXI_vif.ARESETn;
			AXI_Transaction.AWADDR  = AXI_vif.TEST_cp.AWADDR >> 2; 
			AXI_Transaction.AWLEN   = AXI_vif.TEST_cp.AWLEN; 
			AXI_Transaction.AWSIZE  = AXI_vif.TEST_cp.AWSIZE; 
			AXI_Transaction.AWVALID = AXI_vif.TEST_cp.AWVALID;
			AXI_Transaction.WDATA   = AXI_vif.TEST_cp.WDATA;
			AXI_Transaction.WVALID  = AXI_vif.TEST_cp.WVALID;
			AXI_Transaction.WLAST   = AXI_vif.TEST_cp.WLAST;
			AXI_Transaction.BREADY  = AXI_vif.TEST_cp.BREADY;
			AXI_Transaction.ARLEN   = AXI_vif.TEST_cp.ARLEN; 
			AXI_Transaction.ARSIZE  = AXI_vif.TEST_cp.ARSIZE; 
			AXI_Transaction.ARVALID = AXI_vif.TEST_cp.ARVALID;
			AXI_Transaction.RREADY  = AXI_vif.TEST_cp.RREADY;
			AXI_Transaction.ARADDR  = AXI_vif.TEST_cp.ARADDR >> 2; 
			
			//Outputs
			AXI_Transaction.AWREADY = AXI_vif.AWREADY;
			AXI_Transaction.WREADY  = AXI_vif.WREADY ;
			AXI_Transaction.BRESP   = AXI_vif.BRESP  ;
			AXI_Transaction.BVALID  = AXI_vif.BVALID ;
			AXI_Transaction.ARREADY = AXI_vif.ARREADY;
			AXI_Transaction.RDATA   = AXI_vif.RDATA  ;
			AXI_Transaction.RRESP   = AXI_vif.RRESP  ;
			AXI_Transaction.RLAST   = AXI_vif.RLAST  ;
			AXI_Transaction.RVALID  = AXI_vif.RVALID ;
			AXI_Transaction.WLAST   = AXI_vif.TEST_cp.WLAST  ;
			a_p.write(AXI_Transaction);
		end
	endtask
	
endclass

`endif