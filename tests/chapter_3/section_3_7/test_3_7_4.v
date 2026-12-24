module test_3_7_4;
    reg signed [7:0] a;
    initial begin
        a = -8'sd5;
        $display("a = %d", a);
        #1 $finish;
    end
endmodule
