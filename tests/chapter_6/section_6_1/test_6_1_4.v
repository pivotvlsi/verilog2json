module test_6_1_4;
    wire [7:0] a;
    wire [7:0] b;
    assign #10 b = a;
    initial begin
        #15 $finish;
    end
endmodule
