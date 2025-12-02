open_project -reset "test_3mm_4096"
set_top test_3mm
add_files test_3mm_4096.cpp
open_solution "test_3mm_4096"
set_part {xc7a100t-csg324-1}
create_clock -period 10 -name default
csynth_design
close_project
exit
