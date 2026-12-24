module test_6_1_5;
    wire [7:0] a;
    wire [7:0] b;
    assign #(5) b = a;
    initial begin
        #10 $finish;
    end
endmodule
