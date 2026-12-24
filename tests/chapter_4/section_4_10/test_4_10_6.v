module test_4_10_6 #(parameter W = 8, parameter V = 2) (a, b);
    input [W-1:0] a;
    output [V-1:0] b;
    initial begin
        #1 $finish;
    end
endmodule
