module test_4_10_7 #(parameter [7:0] A = 1, B = 2) (x);
    input x;
    initial begin
        #1 $finish;
    end
endmodule
