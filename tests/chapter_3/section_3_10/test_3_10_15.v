module test_3_10_15 (input wire clk);
    reg a;
    always @(
        posedge clk
    )
    begin
        a <= 1;
    end
    initial begin
        #10 $finish;
    end
endmodule
