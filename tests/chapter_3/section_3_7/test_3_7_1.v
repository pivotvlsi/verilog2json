module test_3_7_1;
    wire [31:0] a;
    assign a = 32'hDEAD_BEEF;
    initial begin
        $display("a = %h", a);
        #1 $finish;
    end
endmodule
