module test_7_2_10;
    wire in;
    wire ctrl;
    wire out;
    bufif1 g1(out, in, ctrl);
    initial begin
        #1 $finish;
    end
endmodule
