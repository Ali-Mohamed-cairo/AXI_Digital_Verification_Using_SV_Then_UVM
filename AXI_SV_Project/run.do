vlib work
vlog AXI_Interface.sv axi_memory.v AXI_PortClass.sv AXI_Top.sv axi4.v axi4_assertions.sv +cover=bcesf -covercells
vsim -cover -assertdebug -voptargs=+acc  work.AXI_Top
coverage save -onexit AXI.ucdb
do wave.do
run -all
coverage report -details -output AXI_Cover_rpt.txt
