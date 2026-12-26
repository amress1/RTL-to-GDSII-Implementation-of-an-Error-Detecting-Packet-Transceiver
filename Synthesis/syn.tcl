set design transceiver_top

set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

#set_app_var link_library "* NangateOpenCellLibrary_ss0p95vn40c.db"
#set_app_var target_library "NangateOpenCellLibrary_ss0p95vn40c.db"

set SSDB "NangateOpenCellLibrary_ss0p95vn40c.db"
set FFDB "NangateOpenCellLibrary_ff1p25v0c.db"
set TTDB "NangateOpenCellLibrary_tt1p1v25c.db"

# Standard Cell libraries
set target_library [list $SSDB $TTDB $FFDB]

# Standard Cell & Hard Macros libraries
set link_library [list * $SSDB $TTDB $FFDB]

sh rm -rf work
sh rm -rf report
sh rm -rf output
sh mkdir -p work
sh mkdir -p report
sh mkdir -p output

define_design_lib work -path ./work


analyze -library work -format verilog {../RTL/tx.v ../RTL/rx.v ../RTL/transceiver_top.v}

elaborate $design -lib work
current_design 
check_design

create_clock -name clk -period 1 -waveform {0 0.5} [get_ports clk]
set_input_delay  -max 0.2 -clock [get_clocks clk] [remove_from_collection [all_inputs] [get_ports clk]]
set_output_delay -max 0.2 -clock [get_clocks clk] [all_outputs]
set_clock_uncertainty -setup 0.35 [get_clocks clk]
set_clock_uncertainty -hold  0.05 [get_clocks clk]
set_max_area 0
report_clock
check_timing 

link
report_lib NangateOpenCellLibrary_ss0p95vn40c
report_design

#source ./cons/cons.tcl

write_sdc  output/${design}.sdc 

set_operating_conditions \
    -min_library "NangateOpenCellLibrary_ff1p25v0c" -min "fast" \
    -max_library "NangateOpenCellLibrary_ss0p95vn40c" -max "worst_low"

set_clock_uncertainty -setup 0.41 [get_clocks clk]
compile -map_effort high
set_clock_uncertainty -setup 0.35 [get_clocks clk]
#compile -gate_clock -map_effort high


report_area > ./report/synth_area.rpt
report_cell > ./report/synth_cells.rpt
report_qor  > ./report/synth_qor.rpt
report_resources > ./report/synth_resources.rpt
report_timing -max_paths 10 > ./report/synth_timing.rpt 
report_timing -delay_type min > ./report/synth_timing_hold.rpt
report_power > ./report/synth_power.rpt
#report_clock_gating > ./report/synth_clk_gating.rpt
 
define_name_rules  no_case -case_insensitive
change_names -rule no_case -hierarchy
change_names -rule verilog -hierarchy
set verilogout_no_tri	 true
set verilogout_equation  false

write -hierarchy -format verilog -output output/${design}.v 
write -f ddc -hierarchy -output output/${design}.ddc   
write_sdf output/${design}.sdf

#gui_start
exit
