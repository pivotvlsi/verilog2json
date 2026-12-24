module test_9_2_10;
    event ev;
    initial begin
        -> ev;
        #1 $finish;
    end
endmodule
