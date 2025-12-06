`timescale 1ns/1ps
interface AXI_Interface(input bit ACLK);
	
	int TestCaseNum;
	int RVALID_cnt;
	int Last_RVALID_cnt;
	int unsigned mem_golden[0:1023];
	
	//Inputs
	bit          ARESETn ;
	logic [15:0] AWADDR  ;
	logic [7:0]  AWLEN   ;
	logic [2:0]  AWSIZE  ;
	logic        AWVALID ;
	logic [31:0] WDATA   ;
	logic        WLAST   ;
	logic        WVALID  ;
	logic        BREADY  ;
	logic [15:0] ARADDR  ;
	logic [7:0]  ARLEN   ;
	logic [2:0]  ARSIZE  ;
	logic        ARVALID ;
	logic        RREADY  ;
	
	//Outputs
	logic        AWREADY ;
	logic        WREADY  ;
	logic [1:0]  BRESP   ;
	logic        BVALID  ;
	logic        ARREADY ;
	logic [31:0] RDATA   ;
	logic [1:0]  RRESP   ;
	logic        RLAST   ;
	logic        RVALID  ;
	
	clocking TEST_cp @(posedge ACLK);
		default input #3 output negedge;
		output AWADDR, AWLEN, AWSIZE, AWVALID, WDATA, WLAST,
	           WVALID, BREADY, ARADDR, ARLEN, ARSIZE , ARVALID, RREADY;
	endclocking
	
	modport DUT(input ACLK, ARESETn, AWADDR, AWLEN, AWSIZE, AWVALID, WDATA, WLAST,
	                  WVALID, BREADY, ARADDR, ARLEN, ARSIZE , ARVALID, RREADY,
				output AWREADY, WREADY, BRESP, BVALID, ARREADY, RDATA, RRESP,
				       RLAST, RVALID);
	
	modport TEST(output ARESETn, input ACLK, AWREADY, WREADY, BRESP, BVALID, ARREADY, RDATA, RRESP,
					RLAST, RVALID, clocking TEST_cp);

endinterface