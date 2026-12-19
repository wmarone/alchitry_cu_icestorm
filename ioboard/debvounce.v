module debounce(
    input wire [32:0] clk_base,
    input raw,
    output smooth,
);
    localparam DEBOUNCE_WINDOW = 1000 * 5; //milliseconds
    localparam DEBOUNCE_CLKS = clk_base / DEBOUNCE_WINDOW;

    reg [32:0] delay;
    reg hold;

    assign smooth = hold;

    always @(posedge raw)
    begin
        
    end


endmodule
