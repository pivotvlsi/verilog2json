module mux4to1_tb;
    reg [1:0] sel;
    reg a;
    reg b;
    reg c;
    reg d;
    wire out;
    mux4to1 u1 (.sel(sel), .a(a), .b(b), .c(c), .d(d), .out(out));
    initial begin
        a = 1;
        b = 0;
        c = 1;
        d = 0;
        sel = 2'b00;
        #10 sel = 2'b01;
        #10 sel = 2'b10;
        #10 sel = 2'b11;
        $display("out = %b", out);
        #1 $finish;
    end
endmodule
