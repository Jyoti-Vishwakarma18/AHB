/*____________________________________________________________________________________________________________________________________________

  	  File Name   : ahb_monitor 
   	  Author Name : Jyoti Vishwakarma
   	  class Name  : ahb_monitor
     	  Discription : it is connect to DUT thorugh interface and to refernce model and scoreboad using mailbox so two mailbox are used here
    	  date        : April, 14
          time        : 2:26
______________________________________________________________________________________________________________________________________________
*/
//Gaurd Statement

`ifndef ahb_MON_SV
`define ahb_MON_SV
   class ahb_monitor;
     
      //transcation class handle
      ahb_trans trans_addr, trans_data, trans_mon;
      ahb_trans addr_q[$];
      int beat_size_q[$];
     
      mailbox #(ahb_trans) mon2ref_mbx;  //mailbox for monitor to reference
      mailbox #(ahb_trans) mon2scr_mbx;  //mailbox for monitor to scoreboard

      virtual ahb_inf vifm;      	 //virtual interface of modport of monitor

     function void connect(mailbox #(ahb_trans) mon2ref_mbx, mailbox #(ahb_trans) mon2scr_mbx, virtual ahb_inf vifm);
      this.mon2ref_mbx = mon2ref_mbx;
      this.mon2scr_mbx = mon2scr_mbx;
      this.vifm = vifm;
      endfunction 

   
     task run();

       trans_data = new();
       wait_for_reset_release();

       fork
            begin
            @(vifm.mon_cb);
	    forever begin 
             monitor();  
	    end
            end

            wait_for_reset_assertion();

       join_any
       disable fork;

       wait_for_reset_release();

       endtask
     
     task monitor();

         
       // @(vifm.mon_cb iff (vifm.mon_cb.HREADYOUT && ( vifm.mon_cb.HWRITE === 0)&& ( vifm.mon_cb.HTRANS === 2)))
        @(vifm.mon_cb iff (vifm.mon_cb.HREADYOUT && ( vifm.mon_cb.HTRANS === 2)))
         fork
	 address_phase();
         data_phase();
         join_any

      endtask
    
     task  beat_size_cal(ahb_trans trans_mon);
	 //On basis of hburst -> calculate beat_size which give us addr size();
	 if(vifm.mon_cb.HBURST inside {trans_mon.WRAP8,trans_mon.INCR8})   trans_mon.beat_size = 8; 
	 if(vifm.mon_cb.HBURST inside {trans_mon.WRAP4,trans_mon.INCR4})   trans_mon.beat_size = 4;
	 if(vifm.mon_cb.HBURST inside {trans_mon.WRAP16,trans_mon.INCR16}) trans_mon.beat_size = 16;
	 if(vifm.mon_cb.HBURST == trans_mon.INCR)   trans_mon.beat_size = 10;
	 if(vifm.mon_cb.HBURST == trans_mon.SINGLE) trans_mon.beat_size = 1;
	 beat_size_q.push_back(trans_mon.beat_size);
	endtask
   
    task address_phase();  

      trans_addr = new();
      beat_size_cal(trans_addr);
      repeat(trans_addr.beat_size) begin

         if(trans_addr.haddr_q.size() !=0) @(vifm.mon_cb iff vifm.mon_cb.HREADYOUT ); 
	 trans_addr.HWRITE      = vifm.mon_cb.HWRITE;
         trans_addr.HSEL        = vifm.mon_cb.HSEL;
         trans_addr.HREADYOUT   = vifm.mon_cb.HREADYOUT;
         trans_addr.HREADY      = vifm.mon_cb.HREADY;
         trans_addr.HRESP       = vifm.mon_cb.HRESP;
         trans_addr.haddr_q.push_back (vifm.mon_cb.HADDR);
         trans_addr.htrans_q.push_back(vifm.mon_cb.HTRANS);
         trans_addr.HBURST      = vifm.mon_cb.HBURST;
         trans_addr.HSIZE       = vifm.mon_cb.HSIZE;

      end
      //trans_addr.print(" -- Address Phase in Monitor -- "); 
      trans_mon = new trans_addr; 
      addr_q.push_back(trans_mon);      
      
      endtask
         
    task data_phase();
      
          ahb_trans trans_mon;

          if(vifm.mon_cb.HWRITE == 0) begin
	  @(vifm.mon_cb iff vifm.mon_cb.HREADYOUT);

	  wait(trans_data.hrdata_q.size() == 0); 
	  repeat(beat_size_q.pop_front()) begin
	  if(trans_data.hrdata_q.size() != 0) @(vifm.mon_cb iff vifm.mon_cb.HREADYOUT);
	  trans_data.hrdata_q.push_back(vifm.mon_cb.HRDATA);
          
	  end
          //trans_data.print(" -- Data Phase in Monitor -- "); 
          
	  trans_mon = addr_q.pop_front();
	  trans_mon.hrdata_q  = trans_data.hrdata_q; 
          //trans_mon.print(" -- Monitor -- ");
          mon2ref_mbx.put(trans_mon);
          mon2scr_mbx.put(trans_mon);
          trans_data = new();
          end
	  
	  else
	  begin
	  
	  @(vifm.mon_cb iff vifm.mon_cb.HREADYOUT);

	  wait(trans_data.hwdata_q.size() == 0); 
	  repeat(beat_size_q.pop_front()) begin
	  if(trans_data.hwdata_q.size() != 0) @(vifm.mon_cb iff vifm.mon_cb.HREADYOUT);
	  trans_data.hwdata_q.push_back(vifm.mon_cb.HWDATA);
         // $display($time, " : write_data : %0d ", vifm.mon_cb.HWDATA);
	  end
          //trans_data.print(" -- Data Phase in Monitor -- "); 
          
	  trans_mon = addr_q.pop_front();
	  trans_mon.hwdata_q  = trans_data.hwdata_q; 
          //trans_mon.print(" -- Monitor -- ");
          mon2ref_mbx.put(trans_mon);
          trans_data = new();
          end
	 	      
      endtask

        
       task wait_for_reset_assertion();
       wait(vifm.HRESETn == 1'b0);
       endtask
       
       task wait_for_reset_release();
       wait(vifm.HRESETn == 1'b1);
       endtask
      
 endclass
 `endif


