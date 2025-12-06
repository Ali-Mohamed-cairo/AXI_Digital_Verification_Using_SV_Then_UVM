`include "Macros.sv"
import AXI_PortClass_pkg::*;

module AXI_Testbench(AXI_Interface.TEST AXI_IF);
	
	//Testbench variables
	AXI_PortClass AXI_Ports;
	int StimulusNum;
	int RVALID_cnt;
	int unsigned mem_golden[0:1023];
	bit WriteCases[];
	bit ReadCases[];
	logic [15:0] Write_Addr[];
	logic [7:0]  Write_len[] ;
	logic [15:0] Read_Addr[];
	logic [7:0]  Read_len[] ;
	
	function void Config_Stimulu_Storage();
		begin
			WriteCases = new[StimulusNum];
		    ReadCases  = new[StimulusNum];
			Write_Addr = new[StimulusNum];
			Write_len  = new[StimulusNum];
			Read_Addr  = new[StimulusNum];
			Read_len   = new[StimulusNum];
		end
	endfunction
	
	function void Generate_Stimulus;
		if(AXI_Ports.TestCaseNum == 0) begin
			assert(AXI_Ports.randomize() with { AXI_Ports.ARESETn == 0; }) else $fatal;
		end 
		else begin
			assert(AXI_Ports.randomize()) else $fatal;
		end
		WriteCases[AXI_IF.TestCaseNum] = AXI_Ports.AWVALID;
		Write_Addr[AXI_IF.TestCaseNum] = AXI_Ports.AWADDR;
		Write_len[AXI_IF.TestCaseNum]  = AXI_Ports.AWLEN;
		ReadCases[AXI_IF.TestCaseNum]  = AXI_Ports.ARVALID;
		Read_Addr[AXI_IF.TestCaseNum]  = AXI_Ports.ARADDR;
		Read_len[AXI_IF.TestCaseNum]   = AXI_Ports.ARLEN;
		AXI_Ports.cons_cov.sample();
		AXI_Ports.Transaction_Info(`STIMULUS_GEN);
	endfunction
	
	task Drive_Stimulus;
		begin
			@(AXI_IF.TEST_cp);
			AXI_IF.ARESETn         <= AXI_Ports.ARESETn;
			AXI_IF.TEST_cp.AWADDR  <= AXI_Ports.AWADDR << 2; 
			AXI_IF.TEST_cp.AWLEN   <= AXI_Ports.AWLEN; 
			AXI_IF.TEST_cp.AWSIZE  <= AXI_Ports.AWSIZE; 
			AXI_IF.TEST_cp.AWVALID <= AXI_Ports.AWVALID;
			AXI_IF.TEST_cp.WVALID  <= AXI_Ports.WVALID;
			AXI_IF.TEST_cp.WLAST   <= 0;
			AXI_IF.TEST_cp.BREADY  <= AXI_Ports.BREADY;
			AXI_IF.TEST_cp.ARADDR  <= AXI_Ports.ARADDR << 2; 
			AXI_IF.TEST_cp.ARLEN   <= AXI_Ports.ARLEN; 
			AXI_IF.TEST_cp.ARSIZE  <= AXI_Ports.ARSIZE; 
			AXI_IF.TEST_cp.ARVALID <= AXI_Ports.ARVALID;
			AXI_IF.TEST_cp.RREADY  <= AXI_Ports.RREADY;
			
			if(AXI_Ports.ARESETn == 0) begin
				@(AXI_IF.TEST_cp);
				@(AXI_IF.TEST_cp);
			end
			
			else if(AXI_Ports.AWVALID == 1) begin
				while(!AXI_IF.AWREADY) begin
					@(AXI_IF.TEST_cp);
				end
				@(AXI_IF.TEST_cp);
				AXI_IF.TEST_cp.AWVALID <= 0;
				AXI_IF.TEST_cp.BREADY  <= 0;
				for(int i = 0; i <= (AXI_Ports.AWLEN); i++) begin
					AXI_IF.TEST_cp.WDATA   <= AXI_Ports.WDATA;
					if((AXI_Ports.AWADDR + i) != 1023) begin
						mem_golden[AXI_Ports.AWADDR + i] = AXI_Ports.WDATA;
					end
					if(i == (AXI_Ports.AWLEN)) begin
						AXI_IF.TEST_cp.WLAST   <= 1;
						AXI_IF.TEST_cp.BREADY  <= 1;
					end
					while(AXI_IF.TEST_cp.WVALID == 0) begin
						@(AXI_IF.TEST_cp);
						assert(AXI_Ports.randomize(WVALID)) else $fatal;
						AXI_IF.TEST_cp.WVALID  <= AXI_Ports.WVALID;
					end
					AXI_Ports.AWREADY = AXI_IF.AWREADY;
					AXI_Ports.WREADY  = AXI_IF.WREADY ;
					AXI_Ports.BRESP   = AXI_IF.BRESP  ;
					AXI_Ports.BVALID  = AXI_IF.BVALID ;
					AXI_Ports.ARREADY = AXI_IF.ARREADY;
					AXI_Ports.RDATA   = AXI_IF.RDATA  ;
					AXI_Ports.RRESP   = AXI_IF.RRESP  ;
					AXI_Ports.RLAST   = AXI_IF.RLAST  ;
					AXI_Ports.RVALID  = AXI_IF.RVALID ;
					AXI_Ports.WLAST   = AXI_IF.TEST_cp.WLAST  ; //For coverage
					AXI_Ports.cons_cov.sample();
					AXI_Ports.Transaction_Info(`DRIVER_WRITE);
					@(AXI_IF.TEST_cp);
					assert(AXI_Ports.randomize(WDATA)) else $fatal;
				end
			end
			
			else if(AXI_Ports.ARVALID == 1) begin
				RVALID_cnt  = 0 ;
				while(!AXI_IF.ARREADY) begin
					@(AXI_IF.TEST_cp);
				end
				@(AXI_IF.TEST_cp);
				AXI_IF.TEST_cp.ARVALID <= 0;
				for(int i = 0; i <= (4+(AXI_Ports.ARLEN*3)); i++) begin
					while(AXI_IF.TEST_cp.RREADY  == 0) begin
						@(AXI_IF.TEST_cp);
						assert(AXI_Ports.randomize(RREADY)) else $fatal;
						AXI_IF.TEST_cp.RREADY  <= AXI_Ports.RREADY;
					end
					AXI_Ports.AWREADY = AXI_IF.AWREADY;
					AXI_Ports.WREADY  = AXI_IF.WREADY ;
					AXI_Ports.BRESP   = AXI_IF.BRESP  ;
					AXI_Ports.BVALID  = AXI_IF.BVALID ;
					AXI_Ports.ARREADY = AXI_IF.ARREADY;
					AXI_Ports.RDATA   = AXI_IF.RDATA  ;
					AXI_Ports.RRESP   = AXI_IF.RRESP  ;
					AXI_Ports.RLAST   = AXI_IF.RLAST  ;
					AXI_Ports.RVALID  = AXI_IF.RVALID ;
					if(AXI_Ports.RVALID) begin
						Check_Golden(AXI_Ports.ARADDR+RVALID_cnt);
						RVALID_cnt++;
					end
					AXI_Ports.cons_cov.sample();
					AXI_Ports.Transaction_Info(`DRIVER_READ);
					@(AXI_IF.TEST_cp);
				end
			end
			
		end
	endtask
	
	function void Check_Golden(int Address);
		begin
			if((AXI_Ports.RDATA == mem_golden[Address]) || (Address == 1023)) begin
				$display("Correct retrieving: RDATA = %d, mem_golden = %d, and address = %d", AXI_Ports.RDATA, mem_golden[Address], Address);
			end
			else begin
				$fatal("Errrrrrror, false retrieving: RDATA = %d, mem_golden = %d, and address = %d", AXI_Ports.RDATA, mem_golden[Address], Address);
			end
		end
	endfunction
	
	initial begin
		//initial values
		//AXI_IF.ARESETn <= 0;
		AXI_IF.TEST_cp.AWADDR  <= 0 << 2; 
		AXI_IF.TEST_cp.AWLEN   <= 0; 
		AXI_IF.TEST_cp.AWSIZE  <= 0; 
		AXI_IF.TEST_cp.AWVALID <= 0;
		AXI_IF.TEST_cp.WDATA   <= 02;
		AXI_IF.TEST_cp.WLAST   <= 0;
		AXI_IF.TEST_cp.WVALID  <= 0;
		AXI_IF.TEST_cp.BREADY  <= 0;
		AXI_IF.TEST_cp.ARADDR  <= 0 << 2; 
		AXI_IF.TEST_cp.ARLEN   <= 0; 
		AXI_IF.TEST_cp.ARSIZE  <= 0; 
		AXI_IF.TEST_cp.ARVALID <= 0;
		AXI_IF.TEST_cp.RREADY  <= 0;
		
		AXI_Ports = new();
		AXI_Ports.TestCaseNum = 0;
		RVALID_cnt  = 0 ;
		StimulusNum = 15000;
		
		Config_Stimulu_Storage();
		
		repeat(StimulusNum) begin
			AXI_IF.TestCaseNum = AXI_Ports.TestCaseNum;
			Generate_Stimulus();
			Drive_Stimulus();
			AXI_Ports.TestCaseNum++;
		end
		
		$stop;
	end
	
endmodule