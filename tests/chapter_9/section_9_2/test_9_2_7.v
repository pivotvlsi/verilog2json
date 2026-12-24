module test_9_2_7;
    reg a;
    initial begin
        a = 0;
        repeat (4) begin
            a = ~a;
        end
        #1 $finish;
    end
endmodule
