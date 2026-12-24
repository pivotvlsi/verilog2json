module test_3_10_4 #(
    parameter W = 8,
    parameter D = 4
) (
    input wire [W-1:0] a,
    input wire [W-1:0] b,
    output wire [W-1:0] c
);
    assign c = a & b;
    initial begin
        $display("c = %b", c);
        #1 $finish;
    end
endmodule
