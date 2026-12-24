module test_9_2_9;
    reg a;
    initial begin
        a = 0;
        wait (a == 1);
        $display("a is 1");
        #1 $finish;
    end
endmodule
