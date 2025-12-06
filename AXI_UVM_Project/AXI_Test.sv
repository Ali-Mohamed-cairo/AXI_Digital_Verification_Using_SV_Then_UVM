`ifndef ALU_TEST_SVH
`define ALU_TEST_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Env.sv"
`include "AXI_Seq.sv"

class AXI_Test extends uvm_test;

    AXI_Env env;
    AXI_Sequence seq;
	
	`uvm_component_utils(AXI_Test)

    function new(string name = "AXI_Test", uvm_component parent = null);
	    super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		env = AXI_Env::type_id::create("env", this);
		seq = AXI_Sequence::type_id::create("seq");
		`uvm_info(get_type_name(), "AXI test build phase start", UVM_LOW);
	endfunction
	
	function void end_of_elaboration_phase(uvm_phase phase);
	    super.end_of_elaboration_phase(phase);
		uvm_top.print_topology();
	endfunction
	
	task run_phase(uvm_phase phase);
	    phase.raise_objection(this);
		fork 
			begin
				seq.start(env.agent.sqr);
				#10ns;
			end
			begin
				`uvm_info(get_type_name(), "Starting AXI sequence", UVM_LOW)
				#10ns;
			end
		join
		phase.drop_objection(this);
	endtask
	
endclass

`endif