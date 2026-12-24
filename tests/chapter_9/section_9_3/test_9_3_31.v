module test_9_3_31 (input wire clk);
    reg a;
    reg b;
    reg c;
    always @(posedge clk) begin
        if (a) begin
            if (b)
                c <= 1;
            else
                c <= 0;
        end else begin
            c <= 0;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
