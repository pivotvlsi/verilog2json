module test_9_2_8;
    reg a;
    reg b;
    initial begin
        fork
            a = 1;
            b = 0;
        join
        #1 $finish;
    end
endmodule
