module test_6_2_6;
    reg [7:0] a;
    initial begin
        a = 0;
        a += 5;
        $display("a = %d", a);
        #1 $finish;
    end
endmodule
