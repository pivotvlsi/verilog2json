module test_9_2_11;
    reg clk;
    reg a;
    reg b;
    initial begin
        clk = 0;
        b = 1;
        a = @(posedge clk) b;
        #1 $finish;
    end
endmodule
