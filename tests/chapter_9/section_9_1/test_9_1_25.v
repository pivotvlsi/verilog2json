module test_9_1_25;
    reg [1:0] sel;
    reg [7:0] a;
    reg [7:0] b;
    reg [7:0] c;
    reg [7:0] out;
    initial begin
        sel = 0;
        a = 1;
        b = 2;
        c = 3;
        if (sel == 0) begin
            out = a;
        end else if (sel == 1) begin
            out = b;
        end else begin
            out = c;
        end
        $display("out = %d", out);
        #1 $finish;
    end
endmodule
