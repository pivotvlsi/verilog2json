module test_7_2_2;
    wire a;
    wire b;
    wire out;
    or g1(out, a, b);
    initial begin
        #1 $finish;
    end
endmodule
