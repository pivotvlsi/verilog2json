module test_9_2_1;
    reg [1:0] sel;
    reg out;
    initial begin
        sel = 2'b01;
        case (sel)
            2'b00: out = 0;
            2'b01: out = 1;
            default: out = 0;
        endcase
        #1 $finish;
    end
endmodule
