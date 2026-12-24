module test_9_3_21;
    wire [1:0] sel;
    reg [7:0] out;
    always_comb begin
        if (sel == 0)
            out = 8'h00;
        else if (sel == 1)
            out = 8'h11;
        else
            out = 8'hFF;
    end
    initial begin
        #10 $finish;
    end
endmodule
