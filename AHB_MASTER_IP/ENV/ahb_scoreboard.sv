/////////////////////////////////////////////////
//Author Name: Jyoti Vishwakarma
//Decription : Here it will compare the actual output with the expected output
//given by reference model and actual output was given by monitor so in total
//there will two mailbox

`ifndef AHB_SCOREBOARD_SV
`define AHB_SCOREBOARD_SV

class ahb_scoreboard;

   ahb_trans trans_mon, trans_ref, exp_q[$], act_q[$]; //handle of transcation class

   static int passed_packet_cnt, failed_packet_cnt; 
  
  mailbox #(ahb_trans) scr2ref_mbx;  //mailbox for scoreboard to reference model
  mailbox #(ahb_trans) scr2mon_mbx;  //mailbox for scoreboard to monitor model

  function void connect(mailbox #(ahb_trans) scr2ref_mbx, mailbox #(ahb_trans) scr2mon_mbx);
     this.scr2ref_mbx = scr2ref_mbx;
     this.scr2mon_mbx = scr2mon_mbx;
     endfunction

     task run();
     forever begin
          
	  fork
          
	   begin
	   scr2ref_mbx.get(trans_ref);
           exp_q.push_back(trans_ref);
           end
	   
	   begin
           scr2mon_mbx.get(trans_mon);
	   drop_obj(" -- READ -- ");
           act_q.push_back(trans_mon);
	   end
          
	  join

     check_data();
     end
     endtask

     task check_data();
      
     int pass_count = 0, fail_count = 0;

      ahb_trans  exp_data;
      ahb_trans  act_data;
  
       exp_data = new exp_q.pop_front();
       act_data = new act_q.pop_front();
       //exp_data.print(" -- Eexpected scoreboard --");
       //act_data.print(" -- Actual scoreboard --");

       
       if(exp_data.hrdata_q.size() == act_data.hrdata_q.size()) begin
	       
          $display("\n----------------------------------------------");
          $display("\n       Beat  Expected    Actual    Address");
          foreach(exp_data.hrdata_q[i]) 
	          begin
                       if( exp_data.hrdata_q[i] === act_data.hrdata_q[i])
           		   begin
           		   $display("pass : [%0d]  'h%8h 'h%8h 'h%4h ", i , exp_data.hrdata_q[i], act_data.hrdata_q[i], act_data.haddr_q[i]);
                           pass_count++;
           	           end
           	       else    
           		   begin
           	           $display("fail : [%0d]  'h%8h 'h%8h 'h%4h", i , exp_data.hrdata_q[i], act_data.hrdata_q[i], act_data.haddr_q[i]);
           		   fail_count++;
                           end
                  end
         
          $display("For this packet pass_cnt : %0d and fail_cnt :%0d",pass_count, fail_count);
          $display("----------------------------------------------");
          if(fail_count > 0) failed_packet_cnt++; else passed_packet_cnt++;
       end

       else $error("Expected and Actual data queue size is mismatched");

     endtask


     function summary();
	$display("\n-------------------------------------------------------------");
	$display("              -------- Final Outcome -------");
        $display("Overall Total Pass count : %3d  | Total Fail count : %3d", passed_packet_cnt , failed_packet_cnt); 
	$display("\n-------------------------------------------------------------");
     endfunction

 endclass
 `endif
