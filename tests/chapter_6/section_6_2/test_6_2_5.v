module test_6_2_5;
    wire a;
    reg b;
    always @* begin
        b <= a;
    end
    initial begin
        #1 $finish;
    end
endmodule
