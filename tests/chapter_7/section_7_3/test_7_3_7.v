module test_7_3_7;
    wire [7:0] a;
    wire [7:0] b;
    my_mod #(.W(8)) u1 (.in(a), .out(b));
    initial begin
        #1 $finish;
    end
endmodule
