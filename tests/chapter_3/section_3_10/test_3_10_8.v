module test_3_10_8;
    wire
        a;
    reg
        [7:0]
        b;
    initial begin
        $display("a = %b, b = %b", a, b);
        #1 $finish;
    end
endmodule
