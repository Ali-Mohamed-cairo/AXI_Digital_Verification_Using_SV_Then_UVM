`include "AXI_Interface.sv"
`include "AXI_Test.sv"
//`include "AXI_pkg.sv"

`include "uvm_macros.svh"
import uvm_pkg::*;

module top;
	bit ACLK;
	
    AXI_Interface AXI_vif(.ACLK(ACLK));

    axi4 #(
		.DATA_WIDTH   ( 32  ),
		.ADDR_WIDTH   ( 16  ),
		.MEMORY_DEPTH ( 1024)
	) AXI_DUT(
		.ACLK(ACLK),
		.ARESETn(AXI_vif.ARESETn),
		.AWADDR(AXI_vif.AWADDR),
		.AWLEN(AXI_vif.AWLEN),
		.AWSIZE(AXI_vif.AWSIZE),
		.AWVALID(AXI_vif.AWVALID),
		.AWREADY(AXI_vif.AWREADY),
		.WDATA(AXI_vif.WDATA),
		.WVALID(AXI_vif.WVALID),
		.WLAST(AXI_vif.WLAST),
		.WREADY(AXI_vif.WREADY),
		.BRESP(AXI_vif.BRESP),
		.BVALID(AXI_vif.BVALID),
		.BREADY(AXI_vif.BREADY),
		.ARADDR(AXI_vif.ARADDR),
		.ARLEN(AXI_vif.ARLEN),
		.ARSIZE(AXI_vif.ARSIZE),
		.ARVALID(AXI_vif.ARVALID),
		.ARREADY(AXI_vif.ARREADY),
		.RDATA(AXI_vif.RDATA),
		.RRESP(AXI_vif.RRESP),
		.RVALID(AXI_vif.RVALID),
		.RLAST(AXI_vif.RLAST),
		.RREADY(AXI_vif.RREADY)
	);
    
	bind AXI_DUT axi4_assertions A1(.*);
	
	always begin
	    ACLK = 1;
		forever begin
            #5 ACLK = ~ACLK;		
		end
	end
	
	initial begin
	    uvm_config_db #(virtual AXI_Interface)::set(null, "*", "AXI_vif", AXI_vif);
	    run_test("AXI_Test");
		$stop;
	end
endmodule