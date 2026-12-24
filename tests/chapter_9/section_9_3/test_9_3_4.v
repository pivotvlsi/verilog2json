module test_9_3_4;
    reg a;
    reg b;
    initial begin
        a = 0;
        if (a) begin
            b = 1;
        end else begin
            b = 0;
        end
        $display("b = %b", b);
        #1 $finish;
    end
endmodule
