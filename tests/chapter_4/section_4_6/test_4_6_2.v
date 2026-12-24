module test_4_6_2;
    integer i1 = -10;
    initial begin
        $display("i1 = %d", i1);
        #1 $finish;
    end
endmodule
