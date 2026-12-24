module test_3_7_2;
    wire [3:0] a;
    assign a = 4'b10?1;
    initial begin
        $display("a = %b", a);
        #1 $finish;
    end
endmodule
