module test_9_3_30 (input wire clk);
    reg [1:0] sel;
    reg [7:0] out;
    always @(posedge clk) begin
        if (sel == 0) begin
            out <= 8'h00;
        end else if (sel == 1) begin
            out <= 8'h11;
        end else if (sel == 2) begin
            out <= 8'h22;
        end else begin
            out <= 8'hFF;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
