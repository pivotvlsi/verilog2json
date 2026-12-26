module apb_slave_tb;
    reg pclk;
    reg presetn;
    reg psel;
    reg penable;
    reg pwrite;
    reg [1:0] paddr;
    reg [7:0] pwdata;
    wire [7:0] prdata;
    wire pready;

    apb_slave u1 (.pclk(pclk), .presetn(presetn), .psel(psel), .penable(penable), .pwrite(pwrite), .paddr(paddr), .pwdata(pwdata), .prdata(prdata), .pready(pready));

    always begin
        #5 pclk = ~pclk;
    end

    initial begin
        pclk = 0;
        presetn = 0;
        psel = 0;
        penable = 0;
        pwrite = 0;
        paddr = 2'b00;
        pwdata = 8'h00;

        #10;
        presetn = 1;

        // Write reg0 = 8'hA5
        #10;
        psel = 1;
        pwrite = 1;
        paddr = 2'b00;
        pwdata = 8'hA5;
        penable = 0;
        #10;
        penable = 1;
        #10;
        psel = 0;
        penable = 0;
        pwrite = 0;

        // Write reg1 = 8'h3C
        #10;
        psel = 1;
        pwrite = 1;
        paddr = 2'b01;
        pwdata = 8'h3C;
        penable = 0;
        #10;
        penable = 1;
        #10;
        psel = 0;
        penable = 0;
        pwrite = 0;

        // Write reg2 = 8'h5A
        #10;
        psel = 1;
        pwrite = 1;
        paddr = 2'b10;
        pwdata = 8'h5A;
        penable = 0;
        #10;
        penable = 1;
        #10;
        psel = 0;
        penable = 0;
        pwrite = 0;

        // Write reg3 = 8'hF0
        #10;
        psel = 1;
        pwrite = 1;
        paddr = 2'b11;
        pwdata = 8'hF0;
        penable = 0;
        #10;
        penable = 1;
        #10;
        psel = 0;
        penable = 0;
        pwrite = 0;

        // Read reg0
        #10;
        psel = 1;
        pwrite = 0;
        paddr = 2'b00;
        penable = 0;
        #10;
        penable = 1;
        #5;
        $display("reg0 = %h, pready = %b", prdata, pready);
        #5;
        psel = 0;
        penable = 0;

        // Read reg1
        #10;
        psel = 1;
        pwrite = 0;
        paddr = 2'b01;
        penable = 0;
        #10;
        penable = 1;
        #5;
        $display("reg1 = %h, pready = %b", prdata, pready);
        #5;
        psel = 0;
        penable = 0;

        // Read reg2
        #10;
        psel = 1;
        pwrite = 0;
        paddr = 2'b10;
        penable = 0;
        #10;
        penable = 1;
        #5;
        $display("reg2 = %h, pready = %b", prdata, pready);
        #5;
        psel = 0;
        penable = 0;

        // Read reg3
        #10;
        psel = 1;
        pwrite = 0;
        paddr = 2'b11;
        penable = 0;
        #10;
        penable = 1;
        #5;
        $display("reg3 = %h, pready = %b", prdata, pready);
        #5;
        psel = 0;
        penable = 0;

        #5;
        $finish;
    end
endmodule
