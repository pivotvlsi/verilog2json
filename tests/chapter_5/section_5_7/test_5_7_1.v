module test_5_7_1;
    wire signed [7:0] a;
    wire signed [7:0] b;
    wire signed [8:0] c;
    assign c = $signed(a) + $signed(b);
    initial begin
        #1 $finish;
    end
endmodule
