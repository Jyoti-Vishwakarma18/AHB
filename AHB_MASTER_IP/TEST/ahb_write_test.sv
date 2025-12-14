///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//File Name : test1.sv
//Author Name : Jyoti Vishwakarma
//Date : 10 June
//Description : Read and write operation 
//Verion :1 
//DAy : tuesday
////////////////////////////////////////////////////////////////////////////////////////

//Guard STatement
`ifndef TEST_ONE_SV
`define TEST_ONE_SV

class ahb_write_test extends ahb_gen_base;

  ahb_trans trans_h;
 
  task run(); 
    
   //for write operation
    trans_h = new();
    repeat(3) 
      begin    
        raise_obj("TEST1");
        if(!trans_h.randomize with{HWRITE == 1'b1; }) $error("RANDOMIZATION IS FAILED");
        put_trans(trans_h);
        trans_h.print("TEST_WRITE_GENERATOR");
        wait(item_done);
	drop_obj("TEST1");
      end
           
    endtask
  
endclass
`endif
