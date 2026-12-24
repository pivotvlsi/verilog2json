module test_7_2_12;
    wire in;
    wire ctrl;
    wire out;
    notif1 g1(out, in, ctrl);
    initial begin
        #1 $finish;
    end
endmodule
