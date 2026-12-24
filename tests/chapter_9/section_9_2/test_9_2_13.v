module test_9_2_13;
    wire a;
    reg b;
    initial begin
        b = 1;
        force a = b;
        #10;
        release a;
        #1 $finish;
    end
endmodule
