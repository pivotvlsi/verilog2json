module test_9_2_4;
    reg [3:0] i;
    reg [3:0] sum;
    initial begin
        sum = 0;
        for (i = 0; i < 4; i = i + 1) begin
            sum = sum + i;
        end
        #1 $finish;
    end
endmodule
