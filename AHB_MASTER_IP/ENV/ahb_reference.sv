///////////////////////////////
//Author Name : Jyoti Vishwakarma
//class Name : ahb_ref
//description : Here it creates something like reference model and then give
//expected output which is then compare with actual output
//Date : April 18
//Time : 14.55

`ifndef ahb_REF_SV
`define ahb_REF_SV

class ahb_ref;

  ahb_trans trans_h, exp_data; //handle of transcation class
  //internal slave to duplicate the slave
  bit [`DATA_WIDTH -1 : 0 ] mem [int];

  mailbox #(ahb_trans) ref2mon_mbx;  //mailbox form reference to monitor
  mailbox #(ahb_trans) ref2scr_mbx;  //mailbox for reference to scoreboard

    function void connect (mailbox #(ahb_trans) ref2mon_mbx, mailbox #(ahb_trans) ref2scr_mbx);
      this.ref2mon_mbx = ref2mon_mbx;
      this.ref2scr_mbx = ref2scr_mbx;
      endfunction 
  
    task run(); 
      
      
      forever begin
      ref2mon_mbx.get(trans_h);
      //trans_h.print(" -- Reference Model -- ");
      predict_exp_rd_data(trans_h);
      end

    endtask

    task predict_exp_rd_data(ahb_trans trans_h);
    ahb_trans trans_scr;
    
    if( trans_h.HWRITE == 1) //write opertation 
        begin 
	drop_obj(" -- WRITE -- ");
        foreach(trans_h.haddr_q[i])begin  mem[trans_h.haddr_q[i]] = trans_h.hwdata_q[i];
	//$display("mem[%0d] = %0d | %0d ",trans_h.haddr_q[i], mem[trans_h.haddr_q[i]], trans_h.hwdata_q[i]);
        end
	end

    if( trans_h.HWRITE == 0) //read operation 
        begin
	trans_scr = new trans_h;
        trans_scr.hrdata_q.delete();
        foreach(trans_scr.haddr_q[i]) trans_scr.hrdata_q[i] = mem[trans_scr.haddr_q[i]];
        //trans_scr.print(" -- Reference Model -- ");
        ref2scr_mbx.put(trans_scr);
        end

    endtask

endclass
`endif



