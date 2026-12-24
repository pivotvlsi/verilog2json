module test_7_3_6;
    wire [7:0] bus;
    wire [3:0] nibble;
    my_mod u1 (.data(bus[3:0]), .out(nibble));
    initial begin
        #1 $finish;
    end
endmodule
