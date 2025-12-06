`include "Macros.sv"
package AXI_PortClass_pkg;
	class AXI_PortClass;
		//Inputs to slave
		     bit          ACLK    ;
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
		
		//Outputs from slave
		logic        AWREADY ;
		logic        WREADY  ;
		logic [1:0]  BRESP   ;
		logic        BVALID  ;
		logic        ARREADY ;
		logic [31:0] RDATA   ;
		logic [1:0]  RRESP   ;
	    logic        RLAST   ;
		logic        RVALID  ;
		
		//Testbench signals
		int TestCaseNum;
		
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
		
		covergroup cons_cov;
			AWADDR_cp : coverpoint AWADDR { bins Boundary_Val[] = {[0:1023]}; bins Out_Boundary_Val = {[1024:5000]}; }
			AWSIZE_cp : coverpoint AWSIZE { bins Targeted_Val = {2}; }
			ARSIZE_cp : coverpoint ARSIZE { bins Targeted_Val = {2}; }
			AWLEN_cp  : coverpoint AWLEN  { bins Targeted_Vals[] = {[1:5]}; }
			ARLEN_cp  : coverpoint ARLEN  { bins Targeted_Vals[] = {[1:5]}; }
			AWVALID_cp: coverpoint AWVALID;
			ARVALID_cp: coverpoint ARVALID;
			WVALID_cp : coverpoint WVALID ;
			WDATA_cp  : coverpoint WDATA  ;
			WLAST_cp  : coverpoint WLAST  ;
			BREADY_cp : coverpoint BREADY ;
			ARADDR_cp : coverpoint ARADDR { bins Boundary_Val[] = {[0:1023]}; bins Out_Boundary_Val = {[1024:5000]}; }
			RREADY_cp : coverpoint RREADY ;
			AWREADY_cp: coverpoint AWREADY;
			WREADY_cp : coverpoint WREADY ;
			BRESP_cp  : coverpoint BRESP  { bins Targeted_Val = {0}; }
			BVALID_cp : coverpoint BVALID { bins Targeted_Val = {0}; }
			ARREADY_cp: coverpoint ARREADY;
			RDATA_cp  : coverpoint RDATA  ;
			RRESP_cp  : coverpoint RRESP  { bins Targeted_Val = {0,2}; }
			RLAST_cp  : coverpoint RLAST  ;
			RVALID_cp : coverpoint RVALID ;
		endgroup
		
		function void Transaction_Info(input int Invoke_Src);
			if(Invoke_Src == `STIMULUS_GEN) begin
				$display("\n\n-------------------------------------\n          TestCase %d\n-------------------------------------", TestCaseNum);
				$display("Transaction operation: Write = %d & Read = %d ", AWVALID, ARVALID);
				$display("Initial address:   AWADDR = %d & ARADDR = %d", AWADDR, ARADDR);
				$display("Burst length: AWLEN = %d & ARLEN = %d", AWLEN, ARLEN);
			end
			else if(Invoke_Src == `DRIVER_WRITE)
				$display("Data: WDATA = %d & WVALID = %d", WDATA, WVALID);
			else if(Invoke_Src == `DRIVER_READ)
				$display("Data: RDATA = %d & RVALID = %d", RDATA, RVALID);
		endfunction
		
		
		function new();
			this.cons_cov = new();
		endfunction
		
		
	endclass
endpackage