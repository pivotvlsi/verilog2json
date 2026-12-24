module test_7_2_7;
    wire a;
    wire b;
    wire out;
    nor g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
