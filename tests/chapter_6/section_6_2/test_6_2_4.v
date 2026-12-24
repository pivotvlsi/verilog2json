module test_6_2_4;
    reg clk;
    reg a;
    always @(posedge clk) begin
        a = 1;
    end
    initial begin
        clk = 0;
        #1 $finish;
    end
endmodule
