//////////////////////////////////////////////////////////////////////////////////
//File Name   : interface.sv
//Author Name : Jyoti Vishwakarma
//Version     : 1
//Description : This file consist of all interface= which all connection form dut , coming form master and slave 
//Date : May 14 ,2025
/////////////////////////////////////////////////////////////////////////////////////////


//Gaurd Statement 
`ifndef  AHB_INF_SV
`define  AHB_INF_SV

`include "ahb_define.sv"

interface ahb_inf(input HCLK);

         logic  HRESETn;                  
         logic  HSEL;                     
         logic  [`ADDR_WIDTH - 1 :0]HADDR;
         logic  [`DATA_WIDTH -1 :0]HWDATA;
         logic  HWRITE;                   
         logic  [1:0]HTRANS;              
         logic  [2:0]HBURST;              
         logic  [2:0]HSIZE;               
         logic  [3:0]HPROT;                  
         logic  HREADY;                  
         logic  HRESP;                    
         logic  HREADYOUT;                
         logic  [`DATA_WIDTH -1 : 0]HRDATA;




    clocking drv_cb @(posedge HCLK);
   
        default input #1 output#1;
        output HSEL, HADDR, HWDATA, HWRITE, HTRANS, HBURST, HSIZE,HPROT, HREADY;
	//These output signal will be driven 3ns after the positive edge of
	//clking block
        input HRESP, HRDATA, HREADYOUT;
	//These signal will be sampled 2ns before of positive edge of clocking
	//block
        endclocking

    clocking mon_cb @(posedge HCLK);
        
        default input #5 output #5;
        input HSEL, HWDATA, HWRITE, HADDR, HRESETn, HBURST, HSIZE, HTRANS, HRESP, HREADYOUT, HRDATA , HREADY;
        endclocking
    
endinterface
`endif

 
