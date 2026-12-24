module test_3_7_3;
    reg [7:0] a;
    initial begin
        a = 'b1;
        $display("a = %b", a);
        #1 $finish;
    end
endmodule
