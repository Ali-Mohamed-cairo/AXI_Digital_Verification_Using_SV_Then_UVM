`ifndef ALU_AGENT_SVH
`define AXI_AGENT_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Driver.sv"
`include "AXI_Monitor.sv"
`include "AXI_Sequencer.sv"

class AXI_Agent extends uvm_agent;

	`uvm_component_utils(AXI_Agent)

	uvm_analysis_port #(AXI_Seq_Item) agent_a_p;

	AXI_Driver drv;
	AXI_Sequencer sqr;
	AXI_Monitor mon;
	
    function new(string name = "AXI_Agent", uvm_component parent = null);
	    super.new(name, parent);
		agent_a_p = new("agent_a_p", this);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		drv = AXI_Driver::type_id::create("drv", this);
		sqr = AXI_Sequencer::type_id::create("sqr", this);
		mon = AXI_Monitor::type_id::create("mon", this);
		`uvm_info(get_type_name(), "AXI agent build phase start", UVM_LOW);
	endfunction
	
	function void connect_phase(uvm_phase phase);
	    super.connect_phase(phase);
		`uvm_info(get_type_name(), "This agent connect phase", UVM_LOW);
		drv.seq_item_port.connect(sqr.seq_item_export);
	endfunction
	
endclass

`endif