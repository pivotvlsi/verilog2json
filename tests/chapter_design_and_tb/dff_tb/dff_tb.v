module dff_tb;
    reg clk;
    reg rst;
    reg d;
    wire q;
    dff u1 (.clk(clk), .rst(rst), .d(d), .q(q));
    initial begin
        clk = 0;
        rst = 0;
        d = 0;
        #5 rst = 1;
        #10 d = 1;
        #20 d = 0;
        $display("q = %b", q);
        #1 $finish;
    end
    always begin
        #5 clk = ~clk;
    end
endmodule
