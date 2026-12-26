module and_gate_tb;
    reg a;
    reg b;
    wire out;
    and_gate u1 (.a(a), .b(b), .out(out));
    initial begin
        a = 0;
        b = 0;
        #10 a = 1;
        #10 b = 1;
        #10 a = 0;
        $display("out = %b", out);
        #1 $finish;
    end
endmodule
