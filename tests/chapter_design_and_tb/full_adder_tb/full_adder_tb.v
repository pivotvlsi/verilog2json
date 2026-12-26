module full_adder_tb;
    reg a;
    reg b;
    reg cin;
    wire sum;
    wire cout;
    full_adder u1 (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));
    initial begin
        a = 0;
        b = 0;
        cin = 0;
        #10 a = 1;
        #10 b = 1;
        #10 cin = 1;
        $display("sum = %b, cout = %b", sum, cout);
        #1 $finish;
    end
endmodule
