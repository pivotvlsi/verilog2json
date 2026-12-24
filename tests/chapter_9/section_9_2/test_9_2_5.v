module test_9_2_5;
    reg [3:0] cnt;
    initial begin
        cnt = 0;
        while (cnt < 4) begin
            cnt = cnt + 1;
        end
        #1 $finish;
    end
endmodule
