onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HRESP
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HRDATA
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HREADYOUT
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HSEL
add wave -noupdate -height 25 -expand -group drv_cb -height 25 -radix unsigned /ahb_tb_top/inf/drv_cb/HADDR
add wave -noupdate -height 25 -expand -group drv_cb -height 25 -radix unsigned /ahb_tb_top/inf/drv_cb/HWDATA
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HWRITE
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HTRANS
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HBURST
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HSIZE
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HPROT
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/HREADY
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/inf/drv_cb/drv_cb_event
add wave -noupdate -height 25 -expand -group drv_cb -height 25 /ahb_tb_top/hclk
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HSEL
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HWDATA
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HWRITE
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HADDR
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HRESETn
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HBURST
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HSIZE
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HTRANS
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HRESP
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HREADYOUT
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HRDATA
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/HREADY
add wave -noupdate -height 25 -expand -group mon_cb -height 25 /ahb_tb_top/inf/mon_cb/mon_cb_event
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HRESETn
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HCLK
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HSEL
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HREADYOUT
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HADDR
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HWDATA
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HRDATA
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HWRITE
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HSIZE
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HBURST
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HPROT
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HTRANS
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HREADY
add wave -noupdate -height 25 -expand -group Dut -height 25 /ahb_tb_top/DUT/HRESP
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {137417 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ps} {420 ns}
