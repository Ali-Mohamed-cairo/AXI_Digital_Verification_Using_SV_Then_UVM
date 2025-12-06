`ifndef AXI_DRIVER_SVH
`define AXI_DRIVER_SVH

`include "uvm_macros.svh"
import uvm_pkg::*;

`include "AXI_Seq_Item.sv"

class AXI_Driver extends uvm_driver #(AXI_Seq_Item);

	`uvm_component_utils(AXI_Driver)
	
	virtual AXI_Interface AXI_vif;
	
    function new(string name = "AXI_Driver", uvm_component parent = null);
	    super.new(name, parent);
	endfunction
	
	function void build_phase(uvm_phase phase);
	    super.build_phase(phase);
		`uvm_info(get_type_name(), "AXI driver build phase start", UVM_LOW);
		if(!uvm_config_db #(virtual AXI_Interface)::get(this, "*", "AXI_vif", AXI_vif))
			`uvm_fatal(get_type_name(), "get failed");
	endfunction
	
	task run_phase(uvm_phase phase);
		AXI_vif.TestCaseNum = 0;
	    forever begin
			AXI_Seq_Item AXI_Transaction;
			seq_item_port.get_next_item(AXI_Transaction);
			$display("\n\n-------------------------------------\n          TestCase %d\n-------------------------------------", AXI_vif.TestCaseNum);
			AXI_Transaction.print();
			@(AXI_vif.TEST_cp);
			AXI_vif.ARESETn         <= AXI_Transaction.ARESETn;
			AXI_vif.TEST_cp.AWADDR  <= AXI_Transaction.AWADDR << 2; 
			AXI_vif.TEST_cp.AWLEN   <= AXI_Transaction.AWLEN; 
			AXI_vif.TEST_cp.AWSIZE  <= AXI_Transaction.AWSIZE; 
			AXI_vif.TEST_cp.AWVALID <= AXI_Transaction.AWVALID;
			AXI_vif.TEST_cp.WVALID  <= AXI_Transaction.WVALID;
			AXI_vif.TEST_cp.WLAST   <= 0;
			AXI_vif.TEST_cp.BREADY  <= AXI_Transaction.BREADY;
			AXI_vif.TEST_cp.ARADDR  <= AXI_Transaction.ARADDR << 2; 
			AXI_vif.TEST_cp.ARLEN   <= AXI_Transaction.ARLEN; 
			AXI_vif.TEST_cp.ARSIZE  <= AXI_Transaction.ARSIZE; 
			AXI_vif.TEST_cp.ARVALID <= AXI_Transaction.ARVALID;
			AXI_vif.TEST_cp.RREADY  <= AXI_Transaction.RREADY;
			
			if(AXI_Transaction.ARESETn == 0) begin
				@(AXI_vif.TEST_cp);
				@(AXI_vif.TEST_cp);
			end
			
			else if(AXI_Transaction.AWVALID == 1) begin
				while(!AXI_vif.AWREADY) begin
					@(AXI_vif.TEST_cp);
				end
				@(AXI_vif.TEST_cp);
				AXI_vif.TEST_cp.AWVALID <= 0;
				AXI_vif.TEST_cp.BREADY  <= 0;
				for(int i = 0; i <= (AXI_Transaction.AWLEN); i++) begin
					AXI_vif.TEST_cp.WDATA   <= AXI_Transaction.WDATA;
					if((AXI_Transaction.AWADDR + i) != 1023) begin
						AXI_vif.mem_golden[AXI_Transaction.AWADDR + i] = AXI_Transaction.WDATA;
					end
					if(i == (AXI_Transaction.AWLEN)) begin
						AXI_vif.TEST_cp.WLAST   <= 1;
						AXI_vif.TEST_cp.BREADY  <= 1;
					end
					while(AXI_vif.TEST_cp.WVALID == 0) begin
						@(AXI_vif.TEST_cp);
						assert(AXI_Transaction.randomize(WVALID)) else $fatal;
						AXI_vif.TEST_cp.WVALID  <= AXI_Transaction.WVALID;
					end
					@(AXI_vif.TEST_cp);
					assert(AXI_Transaction.randomize(WDATA)) else $fatal;
				end
			end
			
			else if(AXI_Transaction.ARVALID == 1) begin
				while(!AXI_vif.ARREADY) begin
					@(AXI_vif.TEST_cp);
				end
				@(AXI_vif.TEST_cp);
				AXI_vif.TEST_cp.ARVALID <= 0;
				for(int i = 0; i <= (4+(AXI_Transaction.ARLEN*3)); i++) begin
					while(AXI_vif.TEST_cp.RREADY  == 0) begin
						@(AXI_vif.TEST_cp);
						assert(AXI_Transaction.randomize(RREADY)) else $fatal;
						AXI_vif.TEST_cp.RREADY  <= AXI_Transaction.RREADY;
					end
					@(AXI_vif.TEST_cp);
				end
			end
			AXI_vif.TestCaseNum++;
			seq_item_port.item_done();
		end
	endtask
	
endclass

`endif