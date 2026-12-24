module test_9_2_12;
    reg a;
    wire b;
    initial begin
        assign a = b;
        #10;
        deassign a;
        #1 $finish;
    end
endmodule
