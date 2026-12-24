	module test_3_10_18;
	wire a;
	reg	[7:0]	b;
	assign	b	=	{8{a}};
	initial	begin
		$display("b = %b", b);
		#1 $finish;
	end
	endmodule
