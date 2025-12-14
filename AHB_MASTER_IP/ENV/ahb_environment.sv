////////////////////////////////////////////////////////////////////////////////////////
//File Name :  enviroment_ahb.sv
//Author Name : Jyoti Vishwakarma
//Description : here it will connect all the files which are interence
//, generator, scoreboard, transcation class, driver, defines,etc;
//date : May14
//time : 4:19pm
///////////////////////////////////////////////////////////////////////////////////////

`ifndef AHB_ENV_SV
`define AHB_ENV_SV

// class ram_env extends ram_gen;
class ahb_env ;
  
    //Instantes of all classes
    ahb_driver         driver;
    ahb_gen_base    generator;
    ahb_trans     transcation;
    ahb_monitor       monitor;
    ahb_ref         reference;
    ahb_scoreboard scoreboard;


    //all mailbox
    mailbox #(ahb_trans) gen2drv_mbx;
    mailbox #(ahb_trans) ref2scr_mbx;
    mailbox #(ahb_trans) scr2mon_mbx;
    mailbox #(ahb_trans) ref2mon_mbx;
   
    //all interfaces
    virtual ahb_inf vif;
    virtual ahb_inf vifm;

    //create all objects
    function void build();
        
        gen2drv_mbx = new();
        ref2scr_mbx = new();
        scr2mon_mbx = new();
        ref2mon_mbx = new();

      
        transcation = new();
    //    generator   = new();
        driver      = new();
        monitor     = new();
        reference   = new();
        scoreboard  = new();
       
        endfunction

    //call all verification component connect method here
  
  function void connect(virtual ahb_inf vif, virtual ahb_inf vifm);
          this.vif  =  vif;
          this.vifm = vifm;
          generator.connect(gen2drv_mbx);
          driver.connect(gen2drv_mbx,vif);
          monitor.connect(ref2mon_mbx, scr2mon_mbx, vifm);
          reference.connect(ref2mon_mbx,ref2scr_mbx);
          scoreboard.connect(ref2scr_mbx,scr2mon_mbx);
        endfunction
   
     
    //run all verification component
    task run();
        fork

          generator.run();
          driver.run();
          monitor.run();
          reference.run();
          scoreboard.run();
        
        join_any
       endtask

   
endclass
`endif
