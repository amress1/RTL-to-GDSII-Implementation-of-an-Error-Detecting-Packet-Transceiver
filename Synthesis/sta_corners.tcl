set design transceiver_top
set lib_path "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"
set search_path [list . $lib_path]

sh mkdir -p report

set corners {
    {ss NangateOpenCellLibrary_ss0p95vn40c.db NangateOpenCellLibrary_ss0p95vn40c worst_low}
    {tt NangateOpenCellLibrary_tt1p1v25c.db   NangateOpenCellLibrary_tt1p1v25c   typical}
    {ff NangateOpenCellLibrary_ff1p25v0c.db   NangateOpenCellLibrary_ff1p25v0c   fast}
}

foreach c $corners {
    set tag    [lindex $c 0]
    set db     [lindex $c 1]
    set lib    [lindex $c 2]
    set opcond [lindex $c 3]

    set link_path "* $db"
    set target_library $db

    read_verilog ./output/${design}.v
    current_design $design
    link_design $design

    read_sdc ./output/${design}.sdc
    set_operating_conditions -library $lib $opcond

    update_timing
    report_timing -delay_type max -max_paths 5 > ./report/pt_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 5 > ./report/pt_${tag}_hold.rpt
    report_constraint -all_violators > ./report/pt_${tag}_violators.rpt

    remove_design -all
}

exit
