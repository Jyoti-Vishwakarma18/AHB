///////////////////////////////////////////////////////////////////////////////////////////
//Author Name: Jyoti Vishwakarma
//class Name : ahb_base_test
//date : April 18
//time 4.14
//Description : here it is the base test case for our design
///////////////////////////////////////////////////////////////////////////////////////////

`ifndef AHB_BASE_TEST_SV
`define AHB_BASE_TEST_SV

class ahb_base_test;

      //enviroment handle
      ahb_env      env_h;

      //handle of all testcases
      ahb_write_test        write_test;
      ahb_read_test         read_test;
      
      //all interface 
      virtual ahb_inf vif;
      virtual ahb_inf vifm;


    
//create environment and call its methods here as needed
  function void build();
    
      env_h = new();
      env_h.build();
    
    if($test$plusargs("write") )
      begin
       write_test = new();
       env_h.generator = write_test;      
      end 
       
    if($test$plusargs("read") )
      begin
       read_test = new();
       env_h.generator = read_test;      
      end   
    
  endfunction 
      
  function void connect(virtual ahb_inf vif, virtual ahb_inf vifm);
    
       this.vif = vif;
       this.vifm = vifm;
       env_h.connect(vif, vifm);
       endfunction

  task run();
       env_h.run();
       endtask
  
  endclass

  `endif

