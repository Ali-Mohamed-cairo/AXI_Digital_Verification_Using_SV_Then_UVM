`ifndef ALU_ENV_SVH
`define ALU_ENV_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Agent.sv"
`include "AXI_Coverage.sv"
`include "AXI_Scoreboard.sv"

class AXI_Env extends uvm_env;

	`uvm_component_utils(AXI_Env)

	AXI_Agent agent;
	AXI_Coverage cov;
	AXI_Scoreboard scb;
	
    function new(string name = "AXI_Env", uvm_component parent = null);
	    super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		agent = AXI_Agent::type_id::create("agent", this);
		cov   = AXI_Coverage::type_id::create("cov", this);
		scb   = AXI_Scoreboard::type_id::create("scb", this);
		`uvm_info(get_type_name(), "AXI env build phase start", UVM_LOW);
	endfunction
	
	function void connect_phase(uvm_phase phase);
	    super.connect_phase(phase);
		agent.mon.a_p.connect(scb.a_fifo.analysis_export);
		agent.mon.a_p.connect(cov.Cov_a_fifo.analysis_export);
	endfunction
	
endclass

`endif