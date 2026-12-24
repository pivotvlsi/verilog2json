module test_4_12_2;
    reg signed [15:0] r;
    initial begin
        $display("r = %d", r);
        #1 $finish;
    end
endmodule
