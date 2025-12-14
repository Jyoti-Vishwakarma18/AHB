
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//File Name : testbench_ahb.sv"
//Author Name: Jyoti Vishwakarma
//Version     : 1
//Date        : May 21
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
`timescale 1ns/1ps
`include "ahb_pkg.sv"

module ahb_tb_top();

  import pkg_ahb::*;   //PACKAGE IMPORT

  bit  hclk ;

  ahb_base_test base_test;//HANDLE OF BASE TEST


///GENERATION OF CLK
 initial begin
     hclk = 0;
     forever begin
     #10 hclk = ~hclk;
     end
     end


 
  //INTERFACE
  ahb_inf inf(hclk); 

    //DUT instantiation
 ahb3liten DUT (.HCLK(hclk), .HRESETn(inf.HRESETn), .HSEL(inf.HSEL), .HADDR(inf.HADDR), .HWDATA(inf.HWDATA), .HWRITE(inf.HWRITE), .HSIZE(inf.HSIZE), .HBURST(inf.HBURST), .HPROT(inf.HPROT), .HTRANS(inf.HTRANS), .HREADYOUT(inf.HREADYOUT), .HREADY(inf.HREADY),.HRESP(inf.HRESP), .HRDATA(inf.HRDATA));
   
 
 //TASK FOR RESET 
  
  task reset();
      @(posedge hclk);
      inf.HRESETn = 1'b0;
      @(posedge hclk);
      inf.HRESETn = 1'b1;
      endtask
  
  //TASK FOR RUN
      task run_test();
      base_test = new();
      base_test.build();
      base_test.connect(inf , inf );
      base_test.run();
      endtask
  
 //INTIALIZATION OF RESET 
  initial begin  
     reset();
     end
  
 /*
 //RESET APPLY WHEN TRIGGERED
  initial begin
     forever begin
       $display("________________________________________________________________");
       $display("****************************************************************");
      
       $display("RESET ON DUT IS APPLIED at TIME : %0d", $time);

       $display("****************************************************************");
       $display("________________________________________________________________");
     reset();   
     end
     end
  */
  
 //RUN ALL TEST

  initial begin
  run_test();
  end
       
      

  initial begin
    $dumpfile("dump.vcd");
    $dumpvars;  
   end

 
 initial begin
    #2000; 
    $finish;
   end


initial begin
   wait( pkg_ahb::count == 0); 
   $finish;
   end
   
   final begin
   base_test.env_h.scoreboard.summary();
   end


 
endmodule


 
