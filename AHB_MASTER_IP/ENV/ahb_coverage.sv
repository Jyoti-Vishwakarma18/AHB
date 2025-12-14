//Functional Coverage for AHB Master
//check if for idlle resp is okay or not 

  
 //To check if all HTRANS are hit
 covergroup htrans_trnfr_type ;

  all_hit_htrans : coverpoint act.HTRANS {
                 bins all_hits[] = {[0:3]};
 }                 
  endgroup

  covergroup hburst_trnfr_type;

  all_hit_hburst : coverpoint act.HBURST {
	         bins all_hits_hburst[] = {[0:7]};
  }

//to check if HTRANS transistion form seq to nonseq , busy to idle and , idle to seq.

//illegal bins are idle to seq

  endgroup

//to check if all low and high range address are hit
covergroup low_and_high_addr ;

 low_n_high_rng_addr_cb : coverpoint act.addr[0]{
                      bins all_low_addr  = {[0: 150]};
               	      bins all_high_addr = {[900: 1000]};
 }
 endgroup
                  
//to check if all the low and high range wdata are hit
covergroup low_and_high_data ;

 low_n_high_rng_data_cb : coverpoint act.data[0]{
                      bins all_low_addr  = {[0: 150]};
               	      bins all_high_addr = {[900: 1000]};
 }
 endgroup


//to check if hwrite is transition form 01010 continuesly

covergroup toggle_hwrite ;

  toggle_hwrite_cb : coverpoint act.HWRITE {
	             bins toggle_hwrite_bins     = (1'b1,1'b0 => 1'b0, 1'b1);

	             bins consecutive_read_bins  = (0[*10]);
	             bins consecutive_write_bins = (1[*10]);
 }
 endgroup		   
 
//cross between hwrite and addr and data
covergroup cross_cvg_write_addr_data;

 cross_cvg_wr_addr_data_cb : cross  low_and_high_addr::all_low_addr, toggle_hwrite:: consecutive_read_bins;
 cross_cvg_wr_addr_data_cb : cross  low_and_high_addr::all_high_addr, toggle_hwrite:: consecutive_read_bins;
 cross_cvg_rd_addr_data_cb : cross  low_and_high_addr::all_low_addr, toggle_hwrite:: consecutive_write_bins;
 cross_cvg_rd_addr_data_cb : cross  low_and_high_addr::all_high_addr, toggle_hwrite:: consecutive_write_bins;

endgroup

//illegal haddr must not cross 1KB value
 covergroup addr_limit ;
 
 addr_limit_cb : coverpoint act.addr{
	         illegal_bins limit_addr_bins = {[1024:32768]};
 }
 endgroup

//busy to seq transition
//to check if all hsize is hit
  covergroup hsize_trnfr_type;

  all_hit_hsize : coverpoint act.HSIZE {
	         bins all_hits_hsize[] = {[0:7]};
  }
  endgroup


//to check if addr is algin 
//to check if wrap addres is warapped
//HRESP to idle htrans must be OKAY do creoos of this
//HWRite must be constabt througout the Hbursst operation 
//HReady transistion form 1 1 - 10 -01- 00                               

