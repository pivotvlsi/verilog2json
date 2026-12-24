module test_7_2_4;
    wire a;
    wire out;
    buf g1(out, a);
    initial begin
        #1 $finish;
    end
endmodule
