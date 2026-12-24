module test_7_2_3;
    wire a;
    wire out;
    not g1(out, a);
    initial begin
        #1 $finish;
    end
endmodule
