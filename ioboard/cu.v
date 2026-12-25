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
    output [3:0] en_n,      // Seven segment enable (active low)
    output rdp,
    output [6:0] sseg,
    );

// HX8K clock 
    localparam CLK_BASE = 100000000; // 10ns/clock

// Count up on the LEDs
    ledcounter l1(.clk(clk),
                  .rst_n(rst_n),
                  .led(led));

    ledcounter l2(.clk(clk),
                  .rst_n(rst_n),
                  .led(lb0));

    ledcounter l3(.clk(clk),
                  .rst_n(rst_n),
                  .led(lb1));

    ledcounter l4(.clk(clk),
                  .rst_n(rst_n),
                  .led(lb2));

// One-second timer
    localparam SEC_BASE = 1; // Reduce clock by itself == 1 second cycle
    wire tick_s;
    tick_base sec(.clk_base(CLK_BASE), .div_base(SEC_BASE), .clk_in(clk), .rst_in(rst_n), .clk_out(tick_s));

// Hundredth-second timer
    localparam HUNDREDTH_BASE = 100;
    wire tick_hundredths;
    tick_base hundredths(.clk_base(CLK_BASE), .div_base(HUNDREDTH_BASE), .clk_in(clk), .rst_in(rst_n), .clk_out(tick_hundredths));

// One millisecond timer
    localparam MSEC_BASE = 1000; // Reduce clock by 1000 == 1 msec cycle
    wire tick_ms;
    tick_base msec(.clk_base(CLK_BASE), .div_base(MSEC_BASE), .clk_in(clk), .rst_in(rst_n), .clk_out(tick_ms));

// Toggle the decimal points on all 7-segment displays
    reg rdp_v = 1;
    assign rdp = rdp_v;
    always @(posedge tick_s)
    begin
        rdp_v = ~rdp_v;
    end

// Drive the 7-segment displays
// * Counts up to 0xFFFF then wraps.
// * Ticks the update at 1/100th of a second
// * Visual update clock is 1kHz
    reg [15:0] valu;
    always @(posedge tick_hundredths)
    begin
        if (!rst_n)
            valu = 0;

        valu = valu + 1;
    end

    reg [6:0] seg_out;

    assign sseg = seg_out;

    seven_segment seg(.clk(tick_ms),
                      .rst_n(rst_n),
                      .value(valu),
                      .en_n(en_n),
                      .seg(seg_out));

endmodule
