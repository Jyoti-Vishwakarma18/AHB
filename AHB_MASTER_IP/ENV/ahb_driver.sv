////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//File Name   : driver_ahb.sv
//Author Name : Jyoti Vishwakarma
//Version     : 1 
//Discripton  : it is connect to DUT through interface and to generator through mailbox
//Date : April 14
////////////////////////////////////////////////////////////////////////////////////////////////////////////

`ifndef AHB_DRV_SV
`define AHB_DRV_SV

class ahb_driver;
  
  ahb_trans trans_data;
  ahb_trans trans_drv;
  ahb_trans addr_q[$];
  ahb_trans data_q[$];
  //delcare mailbox
  mailbox #(ahb_trans) gen2drv; 

  //virtual interface
  virtual ahb_inf vif;

 

  function void connect ( mailbox #(ahb_trans) gen2drv, virtual ahb_inf.DRV_MP vif);
    this.gen2drv = gen2drv;
    this.vif = vif;
    endfunction

  task run();
    
    trans_data = new();
    wait_for_reset_release();   
    fork : reset_fork 

        forever begin
	gen2drv.get(trans_drv);
        send_to_dut();
        ->item_done;	
        end
      
        begin
        wait_for_reset_assertion();
        end

    join_any
  
    disable reset_fork;
    wait_for_reset_release();
    endtask
    
   
  
  task send_to_dut();
    
    if(trans_drv.HWRITE == 1)
       begin
       data_q.push_back(trans_drv);
       fork
         address_phase();
         data_phase();
       join_any
       end

    else address_phase();

    endtask 

 task address_phase();
        
       repeat(trans_drv.haddr_q.size()) begin

       @(vif.drv_cb iff vif.drv_cb.HREADYOUT);
       vif.drv_cb.HTRANS <= trans_drv.htrans_q.pop_front(); 
       vif.drv_cb.HBURST <= trans_drv.HBURST; 
       vif.drv_cb.HWRITE <= trans_drv.HWRITE;
       vif.drv_cb.HSIZE  <= trans_drv.HSIZE;     
       vif.drv_cb.HSEL   <= trans_drv.HSEL;
       vif.drv_cb.HPROT  <= trans_drv.HPROT;
       vif.drv_cb.HADDR  <= trans_drv.haddr_q.pop_front();       
       vif.drv_cb.HREADY <= 1'b1;

       end

       endtask 
      
      
   task data_phase();
       
       @(vif.drv_cb);

       wait(trans_data.hwdata_q.size() == 0);

       trans_data = new data_q.pop_front();

       repeat(trans_data.hwdata_q.size()) begin
       @(vif.drv_cb iff vif.drv_cb.HREADYOUT);
       vif.drv_cb.HWDATA <= trans_data.hwdata_q.pop_front();

       end
       endtask
      
    task wait_for_reset_assertion();
    wait(vif.HRESETn == 1'b0);
    endtask
    task wait_for_reset_release();
    wait(vif.HRESETn == 1'b1);
    endtask
  
endclass
`endif


