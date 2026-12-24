module test_6_1_8;
    wire [7:0] out;
    wire [7:0] in;
    assign out[3:0] = in[3:0];
    initial begin
        #1 $finish;
    end
endmodule
