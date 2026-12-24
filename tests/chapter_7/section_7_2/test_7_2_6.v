module test_7_2_6;
    wire a;
    wire b;
    wire out;
    nand g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
