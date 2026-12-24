module test_9_3_10;
    wire a;
    reg b;
    always @* begin
        if (a) begin
            b = 1;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
