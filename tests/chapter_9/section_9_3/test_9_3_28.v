module test_9_3_28 (input wire clk);
    reg a;
    reg b;
    always @(posedge clk) begin
        if (a) begin
            b <= 1;
        end else begin
            b <= 0;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
