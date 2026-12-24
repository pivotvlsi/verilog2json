module    test_3_10_2   (   input    wire    a   ,   input    wire    b   ,   output    wire    c   )  ;
    assign c = a & b;
    initial begin
        $display("c = %b", c);
        #1 $finish;
    end
endmodule
