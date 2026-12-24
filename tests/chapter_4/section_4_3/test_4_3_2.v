module test_4_3_2;
    logic [7:0] l1 = 8'hAB;
    initial begin
        $display("l1 = %h", l1);
        #1 $finish;
    end
endmodule
