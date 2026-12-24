module test_9_3_9;
    wire a;
    reg b;
    always @* begin
        if (a)
            b = 1;
    end
    initial begin
        #10 $finish;
    end
endmodule
