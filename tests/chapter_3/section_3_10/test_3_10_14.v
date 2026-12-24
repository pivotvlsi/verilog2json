module test_3_10_14;
    wire a;
    reg b;
    always @(a)
    begin
        b = a;
    end
    initial begin
        #10 $finish;
    end
endmodule
