`timescale 1ns/1ps

module comb_alu_tb;

reg [7:0] a;
reg [7:0] b;
reg [1:0] op;

wire [7:0] result;

comb_alu uut (
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

initial begin

    $dumpfile("comb_alu.vcd");
    $dumpvars(0, comb_alu_tb);

    a = 10;
    b = 5;
    op = 2'b00;

    #10;

    op = 2'b01;

    #10;

    op = 2'b10;

    #10;

    op = 2'b11;

    #10;

    $finish;

end

endmodule