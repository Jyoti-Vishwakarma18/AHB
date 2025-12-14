/////////////////////////////////////////////////////////////////////////////////////////
//File Name     : define_ahb.sv
//Author Name   : Jyoti Vishwakrama
//Description   : It consist of all define elment used througth the system 
//Date          : may 14 
//Time          : 3 :06 pm
/////////////////////////////////////////////////////////////////////////////////////////

//Gaurd Statement
`ifndef AHB_DEF_SV
`define AHB_DEF_SV

`define ADDR_WIDTH  16 //means here 2 power 16 = 65k location are avialable to store the data
`define DATA_WIDTH  32 // data for trancastion is of 32 bits

//typedef enum bit[2:0] { SINGLE, INCR, WRAP4, INCR4, WRAP8, INCR8, WRAP16, INCR16} hburst;
//typedef enum bit[1:0] { IDLE , BUSY, NONSEQ, SEQ }htrans;


`endif


