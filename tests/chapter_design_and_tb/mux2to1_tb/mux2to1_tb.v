module mux2to1_tb;
    reg a;
    reg b;
    reg sel;
    wire y;

    mux2to1 uut (.a(a), .b(b), .sel(sel), .y(y));

    initial begin
        a = 1'b0;
        b = 1'b1;
        sel = 1'b0;
        #10;
        $display("sel = %b, a = %b, b = %b, y = %b", sel, a, b, y);

        sel = 1'b1;
        #10;
        $display("sel = %b, a = %b, b = %b, y = %b", sel, a, b, y);

        #10 $finish;
    end
endmodule
