module test_4_8_2;
    realtime rt1 = 1.5;
    initial begin
        $display("rt1 = %f", rt1);
        #1 $finish;
    end
endmodule
