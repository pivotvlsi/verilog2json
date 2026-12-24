module test_9_3_32 (input wire clk);
    reg a;
    reg b;
    reg c;
    reg d;
    always @(posedge clk) begin
        if (a) begin
            if (b) begin
                d <= 1;
            end else if (c) begin
                d <= 2;
            end else begin
                d <= 3;
            end
        end else begin
            d <= 0;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
