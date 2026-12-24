// This is a single line comment with /* block comment inside */
module test_3_3_4();
    wire a;
    // /* nested block start
    // still a line comment */
    assign a = 1'b0;
    initial begin
        $display("test_3_3_4 PASSED");
        #1 $finish;
    end
endmodule
