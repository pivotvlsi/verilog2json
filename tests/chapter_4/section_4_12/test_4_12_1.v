module test_4_12_1;
    wire signed [7:0] s;
    initial begin
        $display("s = %d", s);
        #1 $finish;
    end
endmodule
