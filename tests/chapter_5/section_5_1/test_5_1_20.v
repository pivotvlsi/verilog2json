module test_5_1_20;
    wire [7:0] a;
    wire [7:0] b;
    assign b = a <<< 2;
    initial begin
        #1 $finish;
    end
endmodule
