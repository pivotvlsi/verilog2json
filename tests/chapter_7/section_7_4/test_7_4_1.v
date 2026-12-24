module test_7_4_1;
    wire a;
    wire b;
    wire c;
    my_mod u1 (.clk(a & b), .out(c));
    initial begin
        #1 $finish;
    end
endmodule
