vlog -sv serial_multiplier.sv apb_serial_multiplier.sv apb_pwm.sv apb_bus.sv tb_apb_bus.sv
vsim work.tb_apb_bus
do apb_bus_wave.do

run -all