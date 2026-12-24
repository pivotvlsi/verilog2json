module test_9_1_27;
    reg clk;
    reg rst;
    reg [7:0] q;
    always @(posedge clk or negedge rst) begin
        if (!rst) begin
            q <= 0;
        end else begin
            q <= q + 1;
        end
    end
    initial begin
        clk = 0;
        rst = 0;
        #1 $finish;
    end
endmodule
