module test_9_3_11;
    wire a;
    reg b;
    always @* begin
        if (a)
            b = 1;
        else
            b = 0;
    end
    initial begin
        #10 $finish;
    end
endmodule
