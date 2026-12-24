module test_7_3_1;
    wire a;
    wire b;
    wire c;
    my_mod u1 (.in1(a), .in2(b), .out(c));
    initial begin
        #1 $finish;
    end
endmodule
