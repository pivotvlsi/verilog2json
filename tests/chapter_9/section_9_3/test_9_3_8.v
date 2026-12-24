module test_9_3_8;
    reg a;
    reg b;
    reg c;
    reg d;
    initial begin
        a = 1;
        b = 0;
        c = 1;
        if (a) begin
            if (b) begin
                d = 1;
            end else if (c) begin
                d = 2;
            end else begin
                d = 3;
            end
        end else begin
            d = 0;
        end
        $display("d = %b", d);
        #1 $finish;
    end
endmodule
