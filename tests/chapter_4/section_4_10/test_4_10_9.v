module test_4_10_9;
    parameter A = 1;
    parameter A = 2;
    initial begin
        #1 $finish;
    end
endmodule
