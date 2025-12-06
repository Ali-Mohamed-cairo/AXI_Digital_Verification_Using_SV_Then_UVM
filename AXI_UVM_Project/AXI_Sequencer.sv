`ifndef ALU_SEQUENCER_SVH
`define ALU_SEQUENCER_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Sequencer extends uvm_sequencer #(AXI_Seq_Item);

	`uvm_component_utils(AXI_Sequencer)

    function new(string name = "AXI_Sequencer", uvm_component parent = null);
	    super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		`uvm_info(get_type_name(), "AXI sequencer build phase start", UVM_LOW);
	endfunction
	
endclass

`endif