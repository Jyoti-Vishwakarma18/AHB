////////////////////////////////////
//File Name   : gen_base_ahb.sv
//Author Name : Jyoti Vishwakarma
//Description : this will generate all neccesary input port and pass it to
//driver using  mailbox 
/////////////////////////////////////////////////////////////////////////////////////////
//Guard Statement to avoid multiple compilation of a file
 `ifndef AHB_GEN_SV
 `define AHB_GEN_SV

virtual class ahb_gen_base;
ahb_trans trans_gen; 
    mailbox #(ahb_trans) gen2drv_mbx;
    
        function  void connect (mailbox #(ahb_trans) gen2drv_mbx);
         this.gen2drv_mbx = gen2drv_mbx;	 
         endfunction

        pure virtual  task run();

       task put_trans(ahb_trans trans_gen);
       gen2drv_mbx.put(trans_gen);
       endtask
  
  
  
  
  
endclass
`endif


