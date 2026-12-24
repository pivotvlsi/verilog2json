module test_3_10_10 (input wire a, input wire b, input wire c, output wire d);
    assign    d    =    a    &    b    |    c   ;
    initial begin
        $display("d = %b", d);
        #1 $finish;
    end
endmodule
