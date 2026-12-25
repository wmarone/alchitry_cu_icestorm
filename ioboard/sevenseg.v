module nib_to_seg(input [3:0] in,
                  output [7:0] out);
// 1111110 - top
// 1111101 - top right
// 1111011 - bottom right
// 1110111 - bottom
// 1101111 - bottom left
// 1011111 - top left
// 0111111 - middle

    localparam ZERO = 7'b1000000;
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

    always @(in)
    case(in)
        4'b0000: out = ZERO;
        4'b0001: out = ONE;
        4'b0010: out = TWO;
        4'b0011: out = THREE;
        4'b0100: out = FOUR;
        4'b0101: out = FIVE;
        4'b0110: out = SIX;
        4'b0111: out = SEVEN;
        4'b1000: out = EIGHT;
        4'b1001: out = NINE;
        4'b1010: out = A;
        4'b1011: out = B;
        4'b1100: out = C;
        4'b1101: out = D;
        4'b1110: out = E;
        4'b1111: out = F;
    endcase
endmodule

module seven_segment(
    input clk,
    input rst_n,
    input [15:0] value,
    output [3:0] en_n,
    output [7:0] seg,
);
    reg [3:0] nib0 = value[3:0];
    reg [3:0] nib1 = value[7:4];
    reg [3:0] nib2 = value[11:8];
    reg [3:0] nib3 = value[15:12];

    reg [3:0] select = 4'b0001;
    reg [3:0] selectval;

    always @(posedge clk)
    begin
        if (select == 4'b0000)
            select = 4'b0001;

        case (select)
            4'b0000:
                begin
                    select = 4'b0001;
                end
            4'b0001:
                begin
                     selectval = nib2;
                     select = 4'b0010;
                end
            4'b0010:
                begin
                    selectval = nib1;
                    select = 4'b0100;
                end
            4'b0100:
                begin
                    selectval = nib0;
                    select = 4'b1000;
                end
            4'b1000:
                begin
                    selectval = nib3;
                    select = 4'b0001;
                end
            default:
                select = 4'b0000;
        endcase
    end

    assign en_n = ~select;
    nib_to_seg nts(.in(selectval), .out(seg));
endmodule
