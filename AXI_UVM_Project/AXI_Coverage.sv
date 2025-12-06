`ifndef AXI_COVERAGE_SVH
`define AXI_COVERAGE_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Coverage extends uvm_component;

	`uvm_component_utils(AXI_Coverage)
	
	uvm_analysis_export #(AXI_Seq_Item) Cov_a_exp;
	uvm_tlm_analysis_fifo #(AXI_Seq_Item) Cov_a_fifo;
	
	AXI_Seq_Item AXI_Transaction;
	
	covergroup cons_cov;
			AWADDR_cp : coverpoint AXI_Transaction.AWADDR { bins Boundary_Val[] = {[0:1023]}; bins Out_Boundary_Val = {[1024:5000]}; }
			AWSIZE_cp : coverpoint AXI_Transaction.AWSIZE { bins Targeted_Val = {2}; }
			ARSIZE_cp : coverpoint AXI_Transaction.ARSIZE { bins Targeted_Val = {2}; }
			AWLEN_cp  : coverpoint AXI_Transaction.AWLEN  { bins Targeted_Vals[] = {[1:5]}; }
			ARLEN_cp  : coverpoint AXI_Transaction.ARLEN  { bins Targeted_Vals[] = {[1:5]}; }
			AWVALID_cp: coverpoint AXI_Transaction.AWVALID;
			ARVALID_cp: coverpoint AXI_Transaction.ARVALID;
			WVALID_cp : coverpoint AXI_Transaction.WVALID ;
			WDATA_cp  : coverpoint AXI_Transaction.WDATA  ;
			WLAST_cp  : coverpoint AXI_Transaction.WLAST  ;
			BREADY_cp : coverpoint AXI_Transaction.BREADY ;
			ARADDR_cp : coverpoint AXI_Transaction.ARADDR { bins Boundary_Val[] = {[0:1023]}; bins Out_Boundary_Val = {[1024:5000]}; }
			RREADY_cp : coverpoint AXI_Transaction.RREADY ;
			AWREADY_cp: coverpoint AXI_Transaction.AWREADY;
			WREADY_cp : coverpoint AXI_Transaction.WREADY ;
			BRESP_cp  : coverpoint AXI_Transaction.BRESP  { bins Targeted_Val = {0}; }
			BVALID_cp : coverpoint AXI_Transaction.BVALID { bins Targeted_Val = {0}; }
			ARREADY_cp: coverpoint AXI_Transaction.ARREADY;
			RDATA_cp  : coverpoint AXI_Transaction.RDATA  ;
			RRESP_cp  : coverpoint AXI_Transaction.RRESP  { bins Targeted_Val = {0,2}; }
			RLAST_cp  : coverpoint AXI_Transaction.RLAST  ;
			RVALID_cp : coverpoint AXI_Transaction.RVALID ;
		endgroup
		
    function new(string name = "AXI_Coverage", uvm_component parent = null);
	    super.new(name, parent);
		this.cons_cov = new();
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		`uvm_info(get_type_name(), "AXI coverage build phase start", UVM_LOW);
		Cov_a_exp = new("Cov_a_exp", this);
		Cov_a_fifo = new("Cov_a_fifo", this);
	endfunction
	
	function void connect_phase(uvm_phase phase);
	    super.connect_phase(phase);
		`uvm_info(get_type_name(), "This coverage connect phase", UVM_LOW);
		Cov_a_exp.connect(Cov_a_fifo.analysis_export);
	endfunction
	
	task run_phase(uvm_phase phase);
		`uvm_info(get_type_name(), "Entered Coverage run-phase", UVM_LOW);
		forever begin
			Cov_a_fifo.get(AXI_Transaction);
			cons_cov.sample();
		end
	endtask
	
endclass

`endif