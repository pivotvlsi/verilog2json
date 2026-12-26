module apb_slave (
    input wire pclk,
    input wire presetn,
    input wire psel,
    input wire penable,
    input wire pwrite,
    input wire [1:0] paddr,
    input wire [7:0] pwdata,
    output reg [7:0] prdata,
    output wire pready
);
    reg [7:0] reg0;
    reg [7:0] reg1;
    reg [7:0] reg2;
    reg [7:0] reg3;

    assign pready = 1'b1;

    always @(posedge pclk or negedge presetn) begin
        if (!presetn) begin
            reg0 <= 8'h00;
            reg1 <= 8'h00;
            reg2 <= 8'h00;
            reg3 <= 8'h00;
        end else begin
            if (psel && penable && pwrite) begin
                if (paddr == 0)
                    reg0 <= pwdata;
                else if (paddr == 1)
                    reg1 <= pwdata;
                else if (paddr == 2)
                    reg2 <= pwdata;
                else
                    reg3 <= pwdata;
            end
        end
    end

    always @* begin
        prdata = 8'h00;
        if (psel && !pwrite) begin
            if (paddr == 0)
                prdata = reg0;
            else if (paddr == 1)
                prdata = reg1;
            else if (paddr == 2)
                prdata = reg2;
            else
                prdata = reg3;
        end
    end
endmodule
