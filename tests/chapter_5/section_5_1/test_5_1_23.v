module test_5_1_23;
    wire [7:0] a;
    wire r1;
    wire r2;
    wire r3;
    wire r4;
    wire r5;
    wire r6;
    assign r1 = &a;
    assign r2 = |a;
    assign r3 = ^a;
    assign r4 = ~&a;
    assign r5 = ~|a;
    assign r6 = ~^a;
    initial begin
        #1 $finish;
    end
endmodule
