module test_7_3_4;
    wire a;
    wire b;
    wire [1:0] data;
    my_mod u1 (.data({a, b}), .out(data));
    initial begin
        #1 $finish;
    end
endmodule
