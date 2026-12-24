module test_6_1_6;
    wire a;
    wire b;
    wire c;
    wire d;
    assign c = a & b;
    assign d = a | b;
    initial begin
        #1 $finish;
    end
endmodule
