create_clock -name clock1 -period 20 [get_ports {clk1}]

set_input_delay -clock { clock1 } -max 4.5 [get_ports {data*}]
set_input_delay -clock { clock1 } -min 1.75 [get_ports {data*}]

set_input_delay -clock { clock1 } -max 2.5 [get_ports {rd*}]
set_input_delay -clock { clock1 } -min 1.0 [get_ports {rd*}]

set_input_delay -clock { clock1 } -max 2.5 [get_ports {wr*}]
set_input_delay -clock { clock1 } -min 1.0 [get_ports {wr*}]

set_output_delay -clock { clock1 } -max 0.7 [get_ports {q*}]
set_output_delay -clock { clock1 } -min 0.0 [get_ports {q*}]
