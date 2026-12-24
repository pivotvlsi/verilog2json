module test_5_7_2;
    wire [7:0] a;
    wire [7:0] b;
    assign b = $unsigned(a);
    initial begin
        #1 $finish;
    end
endmodule
