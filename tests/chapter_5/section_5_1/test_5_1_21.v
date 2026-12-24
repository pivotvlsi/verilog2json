module test_5_1_21;
    wire signed [7:0] a;
    wire signed [7:0] b;
    assign b = a >>> 2;
    initial begin
        #1 $finish;
    end
endmodule
