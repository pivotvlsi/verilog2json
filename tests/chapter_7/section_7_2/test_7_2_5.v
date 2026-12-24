module test_7_2_5;
    wire a;
    wire b;
    wire out;
    xor g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
