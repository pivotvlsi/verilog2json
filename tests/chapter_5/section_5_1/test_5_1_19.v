module test_5_1_19;
    wire [7:0] a;
    wire [7:0] b;
    wire [15:0] c;
    assign c = a ** b;
    initial begin
        #1 $finish;
    end
endmodule
