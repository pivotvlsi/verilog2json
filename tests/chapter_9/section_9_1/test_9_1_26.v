module test_9_1_26;
    reg clk;
    reg a;
    reg b;
    reg c;
    wire d;
    always @(posedge clk) begin
        a <= b;
    end
    always @* begin
        c = d;
    end
    initial begin
        clk = 0;
        #1 $finish;
    end
endmodule
