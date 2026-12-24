module test_9_3_23;
    wire a;
    wire b;
    reg c;
    always_comb begin
        if (a) begin
            if (b)
                c = 1;
            else
                c = 0;
        end else begin
            c = 0;
        end
    end
    initial begin
        #10 $finish;
    end
endmodule
