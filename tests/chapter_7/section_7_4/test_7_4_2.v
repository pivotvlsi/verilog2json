module test_7_4_2;
    wire a;
    wire b;
    wire out;
    and #(10) g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
