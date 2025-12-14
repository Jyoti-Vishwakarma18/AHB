///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//File Name : test1.sv
//Author Name : Jyoti Vishwakarma
//Date : 10 June
//Description : Read and write operation 
//Verion :1 
//DAy : tuesday
////////////////////////////////////////////////////////////////////////////////////////

//Guard STatement
`ifndef TEST_TWO_SV
`define TEST_TWO_SV

class ahb_read_test extends ahb_gen_base;

  ahb_trans trans_wr, temp_rd_trans, trans_rd;
  ahb_trans que[$];
 
  task run(); 
    
     //for write operation
     repeat(5) 
      begin   

        raise_obj(" -- Read Test -- ");

        trans_wr = new();
        if( !trans_wr.randomize with { HWRITE == 1'b1; } ) $error("RANDOMIZATION IS FAILED");
        temp_rd_trans = new trans_wr;
	que.push_back(temp_rd_trans);

        trans_wr.print(" -- Read Test -- ");
        
        put_trans(trans_wr);

	//drop_obj("TEST2");
        wait(item_done);
      end


     
    //for read operation 
     repeat(5) 
     begin   

        raise_obj(" -- ");

        trans_rd  = que.pop_front();
	trans_rd.HWRITE = 1'b0;
        trans_rd.print(" -- Read Test -- ");

        put_trans(trans_rd);

        wait(item_done);
      end

   //   $display(" addres trans_wr : %0d trans_rd : %0d", trans_wr, trans_rd);
    endtask
  
endclass
`endif
