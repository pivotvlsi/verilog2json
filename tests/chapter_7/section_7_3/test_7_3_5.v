module test_7_3_5;
    wire out;
    my_mod u1 (.en(1'b1), .out(out));
    initial begin
        #1 $finish;
    end
endmodule
