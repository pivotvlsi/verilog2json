module test_9_3_25 (input wire clk);
    reg a;
    reg b;
    always @(posedge clk) begin
        if (a)
            b <= 1;
    end
    initial begin
        #10 $finish;
    end
endmodule
