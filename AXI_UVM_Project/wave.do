onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group Interface_Signals -radix unsigned /top/AXI_vif/TestCaseNum
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARESETn
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ACLK
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/AWREADY
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/AWADDR
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/AWVALID
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/AWSIZE
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/AWLEN
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/RVALID_cnt
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/WREADY
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/WDATA
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/WVALID
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/WLAST
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/BREADY
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/BRESP
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/BVALID
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARREADY
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARADDR
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARVALID
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARSIZE
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/ARLEN
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/RREADY
add wave -noupdate -expand -group Interface_Signals -radix unsigned /top/AXI_vif/RDATA
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/RVALID
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/RLAST
add wave -noupdate -expand -group Interface_Signals /top/AXI_vif/RRESP
add wave -noupdate -divider Memory
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/rst_n
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/clk
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_en
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_we
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_addr
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_rdata
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_wdata
add wave -noupdate -expand -group Memory -childformat {{{/top/AXI_DUT/mem_inst/memory[609]} -radix unsigned} {{/top/AXI_DUT/mem_inst/memory[610]} -radix unsigned}} -subitemconfig {{/top/AXI_DUT/mem_inst/memory[609]} {-height 15 -radix unsigned} {/top/AXI_DUT/mem_inst/memory[610]} {-height 15 -radix unsigned}} /top/AXI_DUT/mem_inst/memory
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/rst_n
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/clk
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_en
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_we
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_addr
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_rdata
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/mem_wdata
add wave -noupdate -expand -group Memory /top/AXI_DUT/mem_inst/memory
add wave -noupdate -divider Golden_Reference
add wave -noupdate -childformat {{{/top/AXI_vif/mem_golden[518]} -radix unsigned} {{/top/AXI_vif/mem_golden[609]} -radix unsigned} {{/top/AXI_vif/mem_golden[610]} -radix unsigned}} -subitemconfig {{/top/AXI_vif/mem_golden[518]} {-height 15 -radix unsigned} {/top/AXI_vif/mem_golden[609]} {-height 15 -radix unsigned} {/top/AXI_vif/mem_golden[610]} {-height 15 -radix unsigned}} /top/AXI_vif/mem_golden
add wave -noupdate -divider Memory
add wave -noupdate -divider Golden_Reference
add wave -noupdate -childformat {{{/top/AXI_vif/mem_golden[518]} -radix unsigned}} -subitemconfig {{/top/AXI_vif/mem_golden[518]} {-height 15 -radix unsigned}} /top/AXI_vif/mem_golden
add wave -noupdate -divider Assertions
add wave -noupdate -expand -group Assertions /uvm_pkg::uvm_reg_map::do_write/#ublk#215181159#1731/immed__1735
add wave -noupdate -expand -group Assertions /uvm_pkg::uvm_reg_map::do_read/#ublk#215181159#1771/immed__1775
add wave -noupdate -expand -group Assertions /AXI_Top_sv_unit::AXI_Driver::run_phase/#ublk#101556644#28/#anonblk#101556644#60#4#/#ublk#101556644#60/immed__75
add wave -noupdate -expand -group Assertions /AXI_Top_sv_unit::AXI_Driver::run_phase/#ublk#101556644#28/#anonblk#101556644#60#4#/#ublk#101556644#60/#ublk#101556644#69/immed__71
add wave -noupdate -expand -group Assertions /AXI_Top_sv_unit::AXI_Driver::run_phase/#ublk#101556644#28/#anonblk#101556644#85#4#/#ublk#101556644#86/immed__88
add wave -noupdate -expand -group Assertions /AXI_Top_sv_unit::AXI_Sequence::body/#ublk#101556644#21/immed__23
add wave -noupdate -expand -group Assertions /AXI_Top_sv_unit::AXI_Sequence::body/#ublk#101556644#26/immed__28
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__hold_valid_until_ready
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__hold_valid_until_ready__1
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__0
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__1
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__2
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__3
add wave -noupdate -expand -group Assertions /top/AXI_DUT/A1/assert__4
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {343765346 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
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
WaveRestoreZoom {343727705 ps} {343891214 ps}
