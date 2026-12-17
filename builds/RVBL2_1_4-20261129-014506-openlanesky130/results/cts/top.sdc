###############################################################################
# Created by write_sdc
# Sun Nov 29 01:47:15 2026
###############################################################################
current_design top
###############################################################################
# Timing Constraints
###############################################################################
create_clock -name clk_i -period 40.0000 [get_ports {clk_i}]
set_clock_transition 0.1500 [get_clocks {clk_i}]
set_clock_uncertainty 0.2500 clk_i
set_propagated_clock [get_clocks {clk_i}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[0]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[1]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[2]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[3]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[4]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[5]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[6]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[7]}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {rst_i}]
set_input_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {rx_i}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[0]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[1]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[2]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[3]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[4]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[5]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[6]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {pins_io[7]}]
set_output_delay 8.0000 -clock [get_clocks {clk_i}] -add_delay [get_ports {tx_o}]
###############################################################################
# Environment
###############################################################################
set_load -pin_load 0.0334 [get_ports {tx_o}]
set_load -pin_load 0.0334 [get_ports {pins_io[7]}]
set_load -pin_load 0.0334 [get_ports {pins_io[6]}]
set_load -pin_load 0.0334 [get_ports {pins_io[5]}]
set_load -pin_load 0.0334 [get_ports {pins_io[4]}]
set_load -pin_load 0.0334 [get_ports {pins_io[3]}]
set_load -pin_load 0.0334 [get_ports {pins_io[2]}]
set_load -pin_load 0.0334 [get_ports {pins_io[1]}]
set_load -pin_load 0.0334 [get_ports {pins_io[0]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {clk_i}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rst_i}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {rx_i}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[7]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[6]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[5]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[4]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[3]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[2]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[1]}]
set_driving_cell -lib_cell sky130_fd_sc_hd__inv_2 -pin {Y} -input_transition_rise 0.0000 -input_transition_fall 0.0000 [get_ports {pins_io[0]}]
set_timing_derate -early 0.9500
set_timing_derate -late 1.0500
###############################################################################
# Design Rules
###############################################################################
set_max_transition 0.7500 [current_design]
set_max_fanout 10.0000 [current_design]
