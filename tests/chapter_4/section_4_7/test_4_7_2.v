module test_4_7_2;
    real r1 = 3.14;
    initial begin
        $display("r1 = %f", r1);
        #1 $finish;
    end
endmodule
