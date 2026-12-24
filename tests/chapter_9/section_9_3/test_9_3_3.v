module test_9_3_3;
    reg a;
    reg b;
    initial begin
        a = 0;
        if (a)
            b = 1;
        else
            b = 0;
        $display("b = %b", b);
        #1 $finish;
    end
endmodule
