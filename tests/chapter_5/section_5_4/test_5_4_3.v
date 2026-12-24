module test_5_4_3;
    wire a;
    wire b;
    wire [2:0] c;
    assign c = {{2{a}}, b};
    initial begin
        #1 $finish;
    end
endmodule
