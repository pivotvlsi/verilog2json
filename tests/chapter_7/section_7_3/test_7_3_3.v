module test_7_3_3;
    wire a;
    wire c;
    my_mod u1 (.in1(a), .in2(), .out(c));
    initial begin
        #1 $finish;
    end
endmodule
