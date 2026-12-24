module test_9_3_17;
    wire a;
    reg b;
    always_comb begin
        if (a)
            b = 1;
    end
    initial begin
        #10 $finish;
    end
endmodule
