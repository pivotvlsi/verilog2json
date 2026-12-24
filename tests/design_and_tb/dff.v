module dff(clk, rst, d, q);
    input clk;
    input rst;
    input d;
    output reg q;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            q <= 0;
        end else begin
            q <= d;
        end
    end
endmodule
