vlib work
vlog tb.v SPI_SLAVE.v RAM.v TOP_SPI_SLAVE.v
vsim -voptargs=+acc tb
add wave *
add wave -position insertpoint  \
sim:/tb/DUFF/rx_data \
sim:/tb/DUFF/rx_valid \
sim:/tb/DUFF/tx_data \
sim:/tb/DUFF/tx_valid
run -all
#quit -sim



