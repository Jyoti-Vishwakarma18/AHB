////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
//File Name    : transcation_ahb.sv
//Author Name  : Jyoti Vishwakarma
//Description  : It consist all the common signal that will be use through out
//the system 
//Date         : May 14
//Day          : Wednesday
//Version      : 1
///////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

//Guard Statement
`ifndef TRANS_AHB_SV
`define TRANS_AHB_SV
`include"ahb_define.sv"

class ahb_trans;

typedef enum bit[2:0] { SINGLE, INCR, WRAP4, INCR4, WRAP8, INCR8, WRAP16, INCR16} hburst;
typedef enum bit[1:0] { IDLE , BUSY, NONSEQ, SEQ } htrans;
typedef enum bit { hread, hwrite } henb;

//Global signal 
bit                            HCLK;
bit                            HRESETn;



//Master signal
rand bit [`ADDR_WIDTH -1:0]    haddr_q[$];
rand bit [`DATA_WIDTH -1 :0]   hwdata_q[$];
rand bit [`DATA_WIDTH -1 :0]   hrdata_q[$];
rand bit [3:0]                 HPROT;
rand bit [2:0]                 HSIZE; 
rand henb                      HWRITE;
rand bit                       HREADY;
rand htrans                    htrans_q[$]; 
rand hburst                    HBURST;


//This signal will be coming form slave
bit                            HRESP;
bit                            HREADYOUT;
bit [31:0]                     HRDATA;
 
//decoder signal
rand bit                       HSEL; //This signal width depends on how many slave are available

//INTERNAL SIGNAL

rand int unsigned              beat_size;        //it represents the no_of_transcation in a burst opertion
rand int unsigned              start_addr = 0;   //strat fo wrap bound;
rand int unsigned              wrap_bound = 0; 
rand int unsigned              min_addr   = 0;   //start limit of wrap bound
rand int unsigned              max_addr   = 0;   //end limit of wrap bound
rand int unsigned              trans_size = 0;
rand int unsigned              align_size;
rand int unsigned              haddr;

   constraint burst_type { HBURST inside {WRAP4, INCR4}  -> beat_size == 4;
                           HBURST inside { WRAP8, INCR8} -> beat_size == 8; 
			   HBURST inside {WRAP16, INCR16}-> beat_size ==16;
			   HBURST == SINGLE -> beat_size == 1;
			   HBURST == INCR -> beat_size == 10; 
			   solve HBURST before beat_size;}

  constraint  size_control   {align_size  != 0; align_size == 2**HSIZE;solve HSIZE before align_size; solve align_size before beat_size;}
  
  constraint  addr_gen {haddr_q.size() == beat_size;
                         foreach(haddr_q[i])

                             {
			      if(HBURST inside {INCR4, INCR, INCR16, INCR8}) if(i !=0) haddr_q[i] == haddr_q[i-1] + align_size;
                              if(HBURST inside {WRAP8, WRAP4, WRAP16}) 
                              {if((haddr_q[i-1] + align_size >= max_addr || haddr_q[i-1] + align_size == max_addr) && i !=0 )haddr_q[i] == min_addr;
                               else  if(i != 0)haddr_q[i] == haddr_q[i-1] + align_size;}
                              } 
                        }
                        
     
  constraint  wrap_boundary { start_addr == haddr_q[0] ;
                              wrap_bound == align_size * beat_size;
                              min_addr  == (start_addr/wrap_bound) * wrap_bound;
                              max_addr  == min_addr + wrap_bound; 
                              solve haddr_q[0] before start_addr;
                              solve wrap_bound before min_addr;
                              solve min_addr before max_addr;
                              solve align_size before wrap_bound;
                              solve max_addr before haddr_q;}

   constraint data_gen    { hwdata_q.size() == beat_size;htrans_q.size() == beat_size;}
   constraint protocol    { HPROT == 4'b0011; HSEL == 1; beat_size < 17; beat_size>0; HSIZE <= 4; haddr_q[0] < 2**10;HREADY ==1;}
   constraint htrans_type { foreach(htrans_q[i]) if(i==0) htrans_q[i] == NONSEQ; else htrans_q[i] == SEQ;}
    
    
   //wrap calculaton  

    //print function 
     function void print(string word);
     $display(" 												");
     $display("======================================================================================================");
     $display("TIME : %0d                               %s                           ",$time,  word);
     $display("``````````````````````````````````````````````````````````````````````````````````````````````````````");

     $display("haddr_q  ->  ");
     foreach(haddr_q[i]) $write(" [%0d] : %4h ",i, haddr_q[i]);
     
     if(HWRITE)begin
     $display("\nhwdata_q  ->  ");
     foreach(hwdata_q[i]) $write(" [%0d] : %8h ",i, hwdata_q[i]);
     end else begin
     $display("\nhrdata_q  ->  ");
     foreach(hrdata_q[i]) $write(" [%0d] : %8h ",i, hrdata_q[i]);
     end
     $display("\nhtrans_q  ->  ");
     foreach(htrans_q[i]) $write(" [%0d] : %8s ",i, htrans_q[i]);

     $display("\nHWRITE : %6s		HBURST  : %6s		HSIZE : %2d		HSEL : %1d ", HWRITE, HBURST, HSIZE, HSEL);
     $display("======================================================================================================");
     endfunction

endclass
`endif


