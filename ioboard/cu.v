module top(
    input clk,              // 100MHz clock
    input rst_n,            // reset button (active low)
    input [7:0] dsw0,       // dip switch bank 1
    input [7:0] dsw1,       // dip switch bank 2
    input [7:0] dsw2,       // dip switch bank 3
    input [4:0] btn,        // buttons (no pulldown)
    output [7:0] led,       // 8 user controllable LEDs
    output [7:0] lb0,       // LED bank 0
    output [7:0] lb1,       // LED bank 1
    output [7:0] lb2,       // LED bank 2
    output [3:0] en,      // Seven segment enable
    output rdp,
    output [6:0] sseg,
    );

// Count up on the LEDs
    ledcounter l1(.clk(clk), .rst_n(rst_n), .led(led));
    ledcounter l2(.clk(clk), .rst_n(rst_n), .led(lb0));
    ledcounter l3(.clk(clk), .rst_n(rst_n), .led(lb1));
    ledcounter l4(.clk(clk), .rst_n(rst_n), .led(lb2));

// One-second period on the decimal point
    localparam CLK_BASE = 100000000;
    localparam SEC_BASE = 4;
    wire tick;
    tick_base sec(.clk_base(CLK_BASE), .div_base(SEC_BASE), .clk_in(clk), .rst_in(rst_n), .clk_out(tick));

    always @(posedge tick)
    begin
        rdp = ~rdp;
    end

// 7-segment toggles
    reg [3:0] en_bits = 4'b0111;
    reg [6:0] seg_bits;

    assign en = en_bits;
    assign sseg = seg_bits;

    sevenseg lsb(.clk(tick), .rst_n(rst_n), .en(en), .sseg(sseg));
    
endmodule
