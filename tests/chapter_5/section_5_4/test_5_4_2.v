module test_5_4_2;
    wire a;
    wire [3:0] b;
    assign b = {4{a}};
    initial begin
        #1 $finish;
    end
endmodule
