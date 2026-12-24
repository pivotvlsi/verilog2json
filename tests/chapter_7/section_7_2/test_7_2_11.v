module test_7_2_11;
    wire in;
    wire ctrl;
    wire out;
    notif0 g1(out, in, ctrl);
    initial begin
        #1 $finish;
    end
endmodule
