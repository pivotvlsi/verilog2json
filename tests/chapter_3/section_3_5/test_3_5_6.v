module test_3_5_6((* port_attr *) a, b);
    input wire a;
    output wire b;
    assign b = a;
    initial begin
        #1 $finish;
    end
endmodule
