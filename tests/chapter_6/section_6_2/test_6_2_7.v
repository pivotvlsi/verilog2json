module test_6_2_7;
    reg [7:0] a;
    initial begin
        a = 10;
        a -= 3;
        $display("a = %d", a);
        #1 $finish;
    end
endmodule
