###############################################################################
# Created by write_sdc
# Sat Apr 18 04:53:41 2026
###############################################################################
current_design cache_controller
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk -period 20.0000 [get_ports {clk}]
set_clock_transition 0.1500 [get_clocks {clk}]
set_clock_uncertainty 0.2500 clk
set_propagated_clock [get_clocks {clk}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[0]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[1]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[2]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[3]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[4]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[5]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[6]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_addr[7]}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_valid}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {resp_ready}]
set_input_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {rst_n}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {hit}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {latency_cycles[0]}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {latency_cycles[1]}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {latency_cycles[2]}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {latency_cycles[3]}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {req_ready}]
set_output_delay 4.0000 -clock [get_clocks {clk}] -add_delay [get_ports {resp_valid}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {hit}]
set_load -pin_load 0.0334 [get_ports {req_ready}]
set_load -pin_load 0.0334 [get_ports {resp_valid}]
set_load -pin_load 0.0334 [get_ports {latency_cycles[3]}]
set_load -pin_load 0.0334 [get_ports {latency_cycles[2]}]
set_load -pin_load 0.0334 [get_ports {latency_cycles[1]}]
set_load -pin_load 0.0334 [get_ports {latency_cycles[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clk}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_valid}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {resp_ready}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_n}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[7]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[6]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[5]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[4]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {req_addr[0]}]
set_timing_derate -early 0.9500
set_timing_derate -late 1.0500
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.7500 [current_design]
set_max_fanout 12.0000 [current_design]
