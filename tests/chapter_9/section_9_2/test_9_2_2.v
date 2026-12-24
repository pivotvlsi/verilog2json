module test_9_2_2;
    reg [1:0] sel;
    reg out;
    initial begin
        sel = 2'b0x;
        casex (sel)
            2'b00: out = 0;
            2'b01: out = 1;
        endcase
        #1 $finish;
    end
endmodule
