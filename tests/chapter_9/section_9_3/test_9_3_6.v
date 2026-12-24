module test_9_3_6;
    reg [1:0] sel;
    reg [7:0] out;
    initial begin
        sel = 2'b10;
        if (sel == 0) begin
            out = 8'h00;
        end else if (sel == 1) begin
            out = 8'h11;
        end else if (sel == 2) begin
            out = 8'h22;
        end else begin
            out = 8'hFF;
        end
        $display("out = %h", out);
        #1 $finish;
    end
endmodule
