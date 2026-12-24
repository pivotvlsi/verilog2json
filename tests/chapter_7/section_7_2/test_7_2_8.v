module test_7_2_8;
    wire a;
    wire b;
    wire out;
    xnor g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
