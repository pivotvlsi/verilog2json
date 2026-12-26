module test_edge_3;
    wire [127:0] wide;
    assign wide = 128'hDEADBEEF_CAFEBABE_12345678_9ABCDEF0;
    initial begin
        #1 $finish;
    end
endmodule
