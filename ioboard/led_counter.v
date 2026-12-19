module ledcounter (
    input clk,
    input rst_n,
    output [7:0] led
);
    reg [31:0] lreg;

    assign led = lreg[31:23];

    always @(posedge clk)
    begin
        if (!rst_n)
        begin
            lreg = 0;
        end
        else
        begin
            lreg = lreg + 1;
        end
    end
endmodule
