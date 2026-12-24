module test_9_3_5;
    reg [1:0] sel;
    reg [7:0] out;
    initial begin
        sel = 2'b01;
        if (sel == 0)
            out = 8'h00;
        else if (sel == 1)
            out = 8'h11;
        else
            out = 8'hFF;
        $display("out = %h", out);
        #1 $finish;
    end
endmodule
