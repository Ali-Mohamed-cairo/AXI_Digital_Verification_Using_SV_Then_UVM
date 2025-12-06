`ifndef AXI_SCOREBOARD_SVH
`define AXI_SCOREBOARD_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Scoreboard extends uvm_scoreboard;

	`uvm_component_utils(AXI_Scoreboard)
	
	virtual AXI_Interface AXI_vif;
	
	uvm_analysis_export #(AXI_Seq_Item) a_exp;
	uvm_tlm_analysis_fifo #(AXI_Seq_Item) a_fifo;
	
    function new(string name = "AXI_Scoreboard", uvm_component parent = null);
	    super.new(name, parent);
		a_exp = new("a_exp", this);
		a_fifo = new("a_fifo", this);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		`uvm_info(get_type_name(), "AXI scoreboard build phase start", UVM_LOW);
		if(!uvm_config_db #(virtual AXI_Interface)::get(this, "*", "AXI_vif", AXI_vif))
			`uvm_fatal(get_type_name(), "get failed");
	endfunction
	
	function void connect_phase(uvm_phase phase);
	    super.connect_phase(phase);
		`uvm_info(get_type_name(), "This scoreboard connect phase", UVM_LOW);
		a_exp.connect(a_fifo.analysis_export);
	endfunction
	
	task run_phase(uvm_phase phase);
		int Address = 0;
		int unsigned Read_Data = 0;
		int New_Read_Flag = 0;
		AXI_Seq_Item AXI_Transaction;
		AXI_vif.RVALID_cnt = 0;
		`uvm_info(get_type_name(), "Entered scoreboard run-phase", UVM_LOW)
		forever begin
			a_fifo.get(AXI_Transaction);
			if(AXI_Transaction.RVALID) begin
				AXI_vif.RVALID_cnt = AXI_vif.RVALID_cnt + 1;
				Address = AXI_Transaction.ARADDR + AXI_vif.RVALID_cnt - 1;
				Read_Data = AXI_vif.mem_golden[Address];
				if(AXI_Transaction.RLAST) begin
					New_Read_Flag = 1;
				end
				while(!AXI_Transaction.RREADY) begin
					a_fifo.get(AXI_Transaction);
					AXI_Transaction.print();
				end
				if((AXI_Transaction.RDATA == Read_Data) || (Address == 1023)) begin
					$display("Correct retrieving: RDATA = %d, mem_golden = %d, and address = %d + %d - 1= %d", AXI_Transaction.RDATA, Read_Data, AXI_Transaction.ARADDR, AXI_vif.RVALID_cnt, Address);
					if(New_Read_Flag) begin
						New_Read_Flag = 0;
						AXI_vif.RVALID_cnt = 0;
					end
				end
				else begin
					$fatal("Errrrrrror, false retrieving: RDATA = %d, mem_golden = %d, and address = %d + %d - 1= %d", AXI_Transaction.RDATA, Read_Data, AXI_Transaction.ARADDR, AXI_vif.RVALID_cnt,  Address);
				end
			end
		end
	endtask

endclass
	
`endif