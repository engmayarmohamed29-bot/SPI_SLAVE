module RAM (
    input [9:0] din,
    input clk, rst, rx_valid,
    output reg [7:0] dout,
    output reg tx_valid
);
parameter MEM_DEPTH = 'd256;
parameter ADDER_SIZE = 'd8;

reg [ADDER_SIZE-1:0] mem [0:MEM_DEPTH-1];
reg [ADDER_SIZE-1:0] wr, rd;

always @(posedge clk) begin
    if (!rst) begin
        dout     <= 0;
        tx_valid <= 0;
    end
    else if (rx_valid) begin
        case (din[9:8])
            'b00: begin wr <= din[7:0];       tx_valid <= 0; end // FIX: clear tx_valid
            'b01: begin mem[wr] <= din[7:0];  tx_valid <= 0; end // FIX: clear tx_valid
            'b10: begin rd <= din[7:0];       tx_valid <= 0; end // FIX: clear tx_valid
            'b11: begin dout <= mem[rd];      tx_valid <= 1; end
            default: tx_valid <= 0;
        endcase
    end
end
endmodule
