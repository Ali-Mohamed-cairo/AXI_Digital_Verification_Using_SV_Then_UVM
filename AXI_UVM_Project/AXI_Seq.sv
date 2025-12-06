`ifndef ALU_SEQUENCE_SVH
`define ALU_SEQ_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Sequence extends uvm_sequence #(AXI_Seq_Item);
    `uvm_object_utils(AXI_Sequence)
	
	function new(string name = "AXI_Sequence");
	    super.new(name);
	endfunction
	
	task body();
		int TestCaseNum = 0;
		AXI_Seq_Item AXI_Transaction;
		repeat(15000) begin
			AXI_Transaction = AXI_Seq_Item::type_id::create("AXI_Seq_Item");
			if(TestCaseNum == 0) begin
				start_item(AXI_Transaction);
				assert(AXI_Transaction.randomize() with { AXI_Transaction.ARESETn == 0; }) else $fatal;
				finish_item(AXI_Transaction);
			end 
			else begin
				start_item(AXI_Transaction);
				assert(AXI_Transaction.randomize()) else $fatal;
				finish_item(AXI_Transaction);
			end
			TestCaseNum++;
		end
	endtask
	
endclass

`endif