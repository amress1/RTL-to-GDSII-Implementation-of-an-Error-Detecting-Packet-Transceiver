set design transceiver_top
set_app_var search_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

read_db NangateOpenCellLibrary_ss0p95vn40c.db

read_verilog -r {../RTL/tx.v ../RTL/rx.v ../RTL/transceiver_top.v}
set_top r:/WORK/${design}

read_verilog -i ./output/${design}.v
set_top i:/WORK/${design}

match
verify

report_matched_points    > ./report/fm_matched.rpt
report_unmatched_points  > ./report/fm_unmatched.rpt
report_failing_points    > ./report/fm_failing.rpt
report_passing_points    > ./report/fm_passing.rpt
report_aborted_points    > ./report/fm_aborted.rpt

exit
