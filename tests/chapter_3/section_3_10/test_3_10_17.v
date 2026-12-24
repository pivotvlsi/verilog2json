module test_3_10_17;
    wire a;
    reg b;
    assign b = a;
    initial begin
        $display("b = %b", b);
        #1 $finish;
    end
endmodule
