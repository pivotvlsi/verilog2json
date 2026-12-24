module test_9_1_24;
    wire a;
    wire b;
    reg c;
    always_comb begin
        c = a & b;
    end
    initial begin
        #1 $finish;
    end
endmodule
