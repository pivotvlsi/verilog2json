module test_9_3_2;
    reg a;
    reg b;
    initial begin
        a = 1;
        if (a) begin
            b = 1;
        end
        $display("b = %b", b);
        #1 $finish;
    end
endmodule
