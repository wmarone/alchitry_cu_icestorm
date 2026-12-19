module sevenseg(
    input clk,
    input rst_n,
    input [7:0] value,
    output [3:0] en,
    output [7:0] sseg
);

// 1111110 - top
// 1111101 - top right
// 1111011 - bottom right
// 1110111 - bottom
// 1101111 - bottom left
// 1011111 - top left
// 0111111 - middle 

   localparam ONE = 7'b1111001;
   localparam TWO = 7'b0100100;
   localparam THREE = 7'b0110000;
   localparam FOUR = 7'b0011001;
   localparam FIVE = 7'b0010010;
   localparam SIX = 7'b0000010;
   localparam SEVEN = 7'b1111000;
   localparam EIGHT = 7'b0000000;
   localparam NINE = 7'b0010000;
   localparam A = 7'b0001000;
   localparam B = 7'b0000011;
   localparam C = 7'b1000110;
   localparam D = 7'b0100001;
   localparam E = 7'b0000110;
   localparam F = 7'b0001110;


   assign sseg = D;

endmodule
