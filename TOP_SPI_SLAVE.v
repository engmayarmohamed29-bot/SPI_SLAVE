module top(
    input MOSI , SS_n , clk , rst,
    output MISO
);
wire [9:0]rx_data;
wire rx_valid , tx_valid;
wire [7:0]tx_data;

SPI_SLAVE dutt(
  .MOSI(MOSI) , 
  .SS_n (SS_n), 
  .tx_valid(tx_valid) ,
  .clk(clk) , 
  .rst(rst),
  .tx_data(tx_data),
  .rx_valid(rx_valid), 
  .MISO(MISO) ,
  .rx_data(rx_data)
);

 RAM m(
   .din(rx_data),
   .clk(clk) ,
   .rst(rst) , 
   .rx_valid(rx_valid),
   .dout(tx_data),
   .tx_valid(tx_valid) 
);

endmodule