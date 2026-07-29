onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group TEST /tb_apb_bus/PCLK
add wave -noupdate -expand -group TEST /tb_apb_bus/PRESETn
add wave -noupdate -expand -group TEST -radix hexadecimal /tb_apb_bus/PADDR
add wave -noupdate -expand -group TEST /tb_apb_bus/PSEL
add wave -noupdate -expand -group TEST /tb_apb_bus/PENABLE
add wave -noupdate -expand -group TEST -color Magenta /tb_apb_bus/PWRITE
add wave -noupdate -expand -group TEST -radix hexadecimal /tb_apb_bus/PWDATA
add wave -noupdate -expand -group TEST /tb_apb_bus/PREADY
add wave -noupdate -expand -group TEST -radix hexadecimal /tb_apb_bus/PRDATA
add wave -noupdate -expand -group TEST /tb_apb_bus/PWM
add wave -noupdate -divider PWM
add wave -noupdate -radix unsigned /tb_apb_bus/dut/u_apb_pwm/period
add wave -noupdate -radix unsigned /tb_apb_bus/dut/u_apb_pwm/pulse
add wave -noupdate -radix unsigned /tb_apb_bus/dut/u_apb_pwm/size
add wave -noupdate /tb_apb_bus/dut/u_apb_pwm/enable
add wave -noupdate /tb_apb_bus/dut/u_apb_pwm/state
add wave -noupdate -color Blue -radix unsigned -childformat {{{/tb_apb_bus/dut/u_apb_pwm/count[31]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[30]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[29]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[28]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[27]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[26]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[25]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[24]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[23]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[22]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[21]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[20]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[19]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[18]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[17]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[16]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[15]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[14]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[13]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[12]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[11]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[10]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[9]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[8]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[7]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[6]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[5]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[4]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[3]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[2]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[1]} -radix unsigned} {{/tb_apb_bus/dut/u_apb_pwm/count[0]} -radix unsigned}} -subitemconfig {{/tb_apb_bus/dut/u_apb_pwm/count[31]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[30]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[29]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[28]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[27]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[26]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[25]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[24]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[23]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[22]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[21]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[20]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[19]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[18]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[17]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[16]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[15]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[14]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[13]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[12]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[11]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[10]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[9]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[8]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[7]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[6]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[5]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[4]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[3]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[2]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[1]} {-color Blue -height 15 -radix unsigned} {/tb_apb_bus/dut/u_apb_pwm/count[0]} {-color Blue -height 15 -radix unsigned}} /tb_apb_bus/dut/u_apb_pwm/count
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PCLK
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PRESETn
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PADDR
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PSEL
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PENABLE
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PWRITE
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PWDATA
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PREADY
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PRDATA
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/PSLAVEERR
add wave -noupdate -expand -group {SERIAL MULTIPLIER} -radix hexadecimal /tb_apb_bus/dut/u_apb_serial_multiplier/mul_a
add wave -noupdate -expand -group {SERIAL MULTIPLIER} -radix hexadecimal /tb_apb_bus/dut/u_apb_serial_multiplier/mul_b
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/mul_out
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/mul_done
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/mul_start
add wave -noupdate -expand -group {SERIAL MULTIPLIER} /tb_apb_bus/dut/u_apb_serial_multiplier/result_ready
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/clk
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/rstn
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/a
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/b
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/start
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/out
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/done
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/state
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/next_state
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/a_reg
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/b_reg
add wave -noupdate -expand -group serial -radix unsigned /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/cnt
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/load
add wave -noupdate -expand -group serial /tb_apb_bus/dut/u_apb_serial_multiplier/serial_multiplier_inst0/shift
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 3} {285000 ps} 0} {{Cursor 4} {125000 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 234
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
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {720300 ps}
