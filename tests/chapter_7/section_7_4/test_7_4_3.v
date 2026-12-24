module test_7_4_3;
    wire [3:0] a;
    wire [3:0] b;
    wire [3:0] out;
    my_mod u1 [3:0] (.in(a), .out(out));
    initial begin
        #1 $finish;
    end
endmodule
