module test_7_2_1;
    wire a;
    wire b;
    wire out;
    and g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
