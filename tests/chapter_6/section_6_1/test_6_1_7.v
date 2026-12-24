module test_6_1_7;
    wire [7:0] out;
    wire in;
    assign out[3] = in;
    initial begin
        #1 $finish;
    end
endmodule
