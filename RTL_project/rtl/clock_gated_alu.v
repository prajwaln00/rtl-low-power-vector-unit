module clock_gated_alu (
    input clk,
    input enable,
    input [7:0] a,
    input [7:0] b,
    input [1:0] op,
    output reg [7:0] result
);

wire gated_clk;

assign gated_clk = clk & enable;

always @(posedge gated_clk)
begin
    case(op)

        2'b00:
            result <= a + b;

        2'b01:
            result <= a - b;

        2'b10:
            result <= a & b;

        2'b11:
            result <= a | b;

    endcase
end

endmodule