# PrimeTime Multi-Corner STA Script for sdet (Post-Synthesis Netlist)

set design       "transceiver_top"
set netlist_file "./output/transceiver_top.v"
set cons_file    "./output/transceiver_top.sdc"
set LIB_PATH     "/home/standard_cell_libraries/NangateOpenCellLibrary_PDKv1_3_v2010_12/lib/Front_End/Liberty/NLDM"

sh rm -rf pt_reports
sh mkdir pt_reports

# Flat list: every 3 elements are {Corner_Tag  DB_Filename  Operating_Condition}
set corners {
    SS_corner  NangateOpenCellLibrary_ss0p95vn40c.db  worst_low
    TT_corner NangateOpenCellLibrary_tt1p1v25c.db typical
    FF_corner  NangateOpenCellLibrary_ff1p25v0c.db   fast
}

foreach {tag db_file op_cond} $corners {

    # 1. Clear previous corner design and libraries from memory
    if {$tag ne "SS_corner"} {
        remove_design -all
    }

    # 2. Load single-corner Liberty DB
    set search_path    [list . $LIB_PATH]
    set target_library [list $db_file]
    set link_library   [list * $db_file]

    # 3. Read synthesized gate-level netlist and link
    read_verilog $netlist_file
    current_design $design
    link_design

    # 4. Set corner operating conditions
    set_operating_conditions $op_cond

    # 5. Apply timing constraints (ideal clock + uncertainty, wire-load delays)
    source $cons_file

    # 6. Update timing and check constraint coverage
    check_timing -verbose > ./pt_reports/${design}_${tag}_check_timing.rpt

    # 7. Generate Setup (max) and Hold (min) timing reports
    report_timing -delay_type max -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_setup.rpt
    report_timing -delay_type min -max_paths 10 -slack_lesser_than 10 > ./pt_reports/${design}_${tag}_hold.rpt

}

exit
