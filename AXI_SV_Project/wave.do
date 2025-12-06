onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TestBench_Signals /AXI_Top/AXI_IF/TEST_cp/TEST_cp_event
add wave -noupdate -expand -group TestBench_Signals /AXI_Top/ACLK
add wave -noupdate -expand -group TestBench_Signals -radix unsigned /AXI_Top/AXI_IF/TestCaseNum
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/ARESETn
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/AWADDR
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/AWVALID
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/AWLEN
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/AWSIZE
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB -radix hexadecimal /AXI_Top/AXI_IF/TEST_cp/WDATA
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/WVALID
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/WLAST
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/ARADDR
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/ARVALID
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/ARLEN
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/ARSIZE
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/RREADY
add wave -noupdate -expand -group TestBench_Signals -expand -group O/P_TB /AXI_Top/AXI_IF/TEST_cp/BREADY
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/AWREADY
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/WREADY
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/ARREADY
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/RDATA
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/RVALID
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/RLAST
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/RRESP
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/BRESP
add wave -noupdate -expand -group TestBench_Signals -expand -group I/P_TB /AXI_Top/AXI_IF/BVALID
add wave -noupdate -expand -group TestBench_Signals /AXI_Top/AXI_IF/TEST_cp/TEST_cp_event
add wave -noupdate -expand -group TestBench_Signals /AXI_Top/ACLK
add wave -noupdate -expand -group Memory_Unit /AXI_Top/AXI_DUT/mem_inst/mem_en
add wave -noupdate -expand -group Memory_Unit -radix unsigned /AXI_Top/AXI_DUT/mem_inst/mem_addr
add wave -noupdate -expand -group Memory_Unit /AXI_Top/AXI_DUT/mem_inst/mem_we
add wave -noupdate -expand -group Memory_Unit /AXI_Top/AXI_DUT/mem_inst/mem_wdata
add wave -noupdate -expand -group Memory_Unit /AXI_Top/AXI_DUT/mem_inst/mem_rdata
add wave -noupdate -expand -group Memory_Unit -childformat {{{/AXI_Top/AXI_DUT/mem_inst/memory[1018]} -radix unsigned}} -subitemconfig {{/AXI_Top/AXI_DUT/mem_inst/memory[1018]} {-height 15 -radix unsigned}} /AXI_Top/AXI_DUT/mem_inst/memory
add wave -noupdate -expand -group DUT_Signals /AXI_Top/AXI_DUT/ACLK
add wave -noupdate -expand -group DUT_Signals /AXI_Top/AXI_DUT/ARESETn
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/AWADDR
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/AWVALID
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/AWLEN
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/AWSIZE
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/WDATA
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/WVALID
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/WLAST
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/BREADY
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/ARADDR
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/ARVALID
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/ARSIZE
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/ARLEN
add wave -noupdate -expand -group DUT_Signals -expand -group I/P_Slave_DUT /AXI_Top/AXI_DUT/RREADY
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/AWREADY
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/WREADY
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/BRESP
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/BVALID
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/ARREADY
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/RDATA
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/RVALID
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/RLAST
add wave -noupdate -expand -group DUT_Signals -expand -group O/P_Slave_DUT /AXI_Top/AXI_DUT/RRESP
add wave -noupdate -expand -group DUT_Signals /AXI_Top/AXI_DUT/ACLK
add wave -noupdate -expand -group DUT_Signals /AXI_Top/AXI_DUT/ARESETn
add wave -noupdate /AXI_Top/tb/mem_golden
add wave -noupdate -divider Assertions
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__hold_valid_until_ready
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__hold_valid_until_ready__1
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__0
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__1
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__2
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__3
add wave -noupdate -expand -group Assertions /AXI_Top/AXI_DUT/A1/assert__4
add wave -noupdate -expand -group Assertions /AXI_Top/tb/Generate_Stimulus/#ublk#208145944#30/immed__31
add wave -noupdate -expand -group Assertions /AXI_Top/tb/Generate_Stimulus/#ublk#208145944#33/immed__34
add wave -noupdate /AXI_Top/AXI_DUT/write_boundary_cross
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {44879177 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 163
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {143811 ps}
