module test_9_3_1;
    reg a;
    reg b;
    initial begin
        a = 1;
        if (a)
            b = 1;
        $display("b = %b", b);
        #1 $finish;
    end
endmodule
