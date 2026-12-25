module tick_base (
    input wire [31:0] clk_base,
    input wire [31:0] div_base,
	input wire clk_in,
    input wire rst_in,
	output wire clk_out
);
	reg [31:0] delay;
    reg hold;

	assign clk_out = hold;

	always @(posedge clk_in)
    begin
        if (rst_in)
            delay <= clk_base;

        if (delay == 0)
        begin
            hold  = ~hold;
            delay <= clk_base / div_base;
        end
        else
            delay <= delay - 1;
    end
endmodule

