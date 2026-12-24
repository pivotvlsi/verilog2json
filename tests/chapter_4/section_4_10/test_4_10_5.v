module test_4_10_5;
    localparam [7:0] MASK = 8'hFF;
    wire [7:0] a;
    assign a = MASK;
    initial begin
        $display("a = %h", a);
        #1 $finish;
    end
endmodule
