module test_7_3_2;
    wire a;
    wire b;
    wire c;
    my_mod u1 (a, b, c);
    initial begin
        #1 $finish;
    end
endmodule
