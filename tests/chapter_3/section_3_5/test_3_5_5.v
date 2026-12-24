(* This is a
   multi-line
   attribute *)
module test_3_5_5();
    wire a;
    assign a = 1'b1;
    initial begin
        $display("test_3_5_5 PASSED");
        #1 $finish;
    end
endmodule
