vlib work
vlog -f src_files.list +cover=bcesf -covercells
vsim -cover -assertdebug -voptargs=+acc  work.top
coverage save -onexit AXI_UVM.ucdb
do wave.do
run -all
coverage report -details -output AXI_UVM_Cover_rpt.txt
