module test_5_4_1;
    wire a;
    wire b;
    wire c;
    wire [2:0] d;
    assign d = {a, {b, c}};
    initial begin
        #1 $finish;
    end
endmodule
