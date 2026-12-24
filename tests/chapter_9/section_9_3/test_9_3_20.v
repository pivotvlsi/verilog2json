module test_9_3_20;
    wire a;
    reg b;
    always_comb begin
        if (a) begin
            b = 1;
        end else begin
            b = 0;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
