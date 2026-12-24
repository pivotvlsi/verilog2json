module test_4_9_2;
    time t1 = 100;
    initial begin
        $display("t1 = %0d", t1);
        #1 $finish;
    end
endmodule
