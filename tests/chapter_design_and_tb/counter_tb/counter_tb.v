module counter_tb;
    reg clk;
    reg rst;
    wire [3:0] count;
    counter u1 (.clk(clk), .rst(rst), .count(count));
    initial begin
        clk = 0;
        rst = 0;
        #5 rst = 1;
        #100;
        $display("count = %d", count);
        #1 $finish;
    end
    always begin
        #5 clk = ~clk;
    end
endmodule
