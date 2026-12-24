module test_9_3_29 (input wire clk);
    reg [1:0] sel;
    reg [7:0] out;
    always @(posedge clk) begin
        if (sel == 0)
            out <= 8'h00;
        else if (sel == 1)
            out <= 8'h11;
        else
            out <= 8'hFF;
    end
    initial begin
        #10 $finish;
    end
endmodule
