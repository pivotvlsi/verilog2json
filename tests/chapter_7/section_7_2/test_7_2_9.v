module test_7_2_9;
    wire in;
    wire ctrl;
    wire out;
    bufif0 g1(out, in, ctrl);
    initial begin
        #1 $finish;
    end
endmodule
