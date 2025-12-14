

compile :
	vlog +acc ../RTL/design.sv ../TEST/ahb_pkg.sv ../TOP/testbench.sv +incdir+../ENV +incdir+../TEST

run : 
	vsim -vopt ahb_tb_top +read  -do "do wave.do; run -all; exit" 

run_gui : 
	vsim -vopt ahb_tb_top +to -c -do "run -all; exit" 
	
