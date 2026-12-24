module test_3_10_6;

    wire a;

    wire b;

    reg c;

    initial begin
        $display("a = %b", a);
        #1 $finish;
    end

endmodule
