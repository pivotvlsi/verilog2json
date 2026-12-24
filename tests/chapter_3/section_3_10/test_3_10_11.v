module test_3_10_11 (input wire [7:0] a, input wire [7:0] b, output wire [7:0] c);
    assign c = a
             + b;
    initial begin
        $display("c = %h", c);
        #1 $finish;
    end
endmodule
