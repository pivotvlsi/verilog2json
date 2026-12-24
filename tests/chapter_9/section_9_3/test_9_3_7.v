module test_9_3_7;
    reg a;
    reg b;
    reg c;
    initial begin
        a = 1;
        b = 1;
        if (a) begin
            if (b)
                c = 1;
            else
                c = 0;
        end else begin
            c = 0;
        end
        $display("c = %b", c);
        #1 $finish;
    end
endmodule
