module SPI_SLAVE
#(
    parameter IDILE='b00,
    parameter WRITE='b01,
    parameter CHK_CMD='b10,
    parameter READ_ADD='b11,
    parameter READ_DATA='b100
     
)(
    input MOSI , SS_n, tx_valid , clk , rst,
    input[7:0] tx_data ,
    output reg rx_valid, MISO ,
    output reg [9:0]rx_data
);
reg [3:0] counter=0 ;
reg [3:0] counter_2=0 ;
reg [9:0]mem;
reg  flag_rd;
(* fsm_encoding = "gray" *)reg [2:0] ns , cs;



always@(posedge clk) begin
if(!rst) cs<=IDILE;
else cs<=ns;
end

always@(*) begin
case(cs)
'b00: begin if(SS_n) ns=IDILE;
            else ns=CHK_CMD;
      end 
'b01:begin if(SS_n ) ns=IDILE;
           else  ns=WRITE;
     end      
'b10: begin if(SS_n) ns=IDILE;
            else if(!SS_n && !MOSI) ns= WRITE;
            else if(!SS_n && MOSI && flag_rd) ns=READ_DATA;
            else if(!SS_n && MOSI && !flag_rd) ns=READ_ADD;
      end
'b11: begin if(!SS_n) ns=READ_ADD;
            else  ns=IDILE;  
      end  
'b100: begin if(SS_n) ns=IDILE;
             else ns=READ_DATA;  
       end          
endcase
end

//from parallel to series

always@(posedge clk) begin
if (!rst) begin   rx_data <= 0; rx_valid<=0; counter<=0; end
else if(cs== WRITE || cs==READ_ADD || cs==READ_DATA) begin                 
if(counter!= 'd9) begin
mem[9-counter]<=MOSI ;
counter<=counter+1 ;
rx_valid<=0;
end
else begin rx_data <= {mem[9:1],MOSI};
           rx_valid<=1;
     counter <=0;
     end

end
else begin  rx_data <= 0; 
rx_valid<=0;
counter <=0; end
end

// from series to par

always@(posedge clk)begin
if (!rst) begin  MISO<=0 ; counter_2<=0; end
else if(cs==READ_DATA && tx_valid) begin                 
if(counter_2!= 'd7) begin
MISO<=tx_data[7-counter_2] ;
counter_2<=counter_2+1 ;
end
else begin 
     counter_2<=0;
     MISO<=tx_data[0] ;
     end

end
else begin  MISO <= 0; counter_2<=0;end
end

always@(posedge clk) begin
if(!rst) flag_rd<=0;
else if (cs==READ_ADD && SS_n) flag_rd<=1;
     else if (cs == READ_DATA && SS_n)  flag_rd <= 0;

end


endmodule