/////////////////////////////////////////////////////////////////////////////////////////////////
//File Name : pkg_ahb.sv
//Author Name : Jyoti Vishwakarma
//Version     : 1
//Description ; This include all file of AHB environment - also sequence of include also matter alot/
/////////////////////////////////////////////////////////////////////////////////////

`include "ahb_interface.sv"

package pkg_ahb;
static int count =0;
event item_done;

    `include "ahb_define.sv"
    `include "ahb_transaction.sv"
    `include "ahb_driver.sv"
    `include "ahb_gen_base.sv"
    `include "ahb_monitor.sv"
    `include "ahb_reference.sv"
    `include "ahb_scoreboard.sv"
    `include "ahb_write_test.sv"
    `include "ahb_read_test.sv"
    `include "ahb_environment.sv"

    `include "ahb_base_test.sv"
 
function void raise_obj(string word);
     count++;
     //$display($time," : %s RAISE _OBJECTION count :%0d ",word, count);
endfunction 
function void drop_obj(string word);
     count--;
     //$display($time," : %s DROP _OBJECTION count :%0d", word, count);
endfunction

endpackage
