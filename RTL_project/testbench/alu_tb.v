`timescale 1ns/1ps

module alu_tb;

reg clk;
reg [7:0] a;
reg [7:0] b;
reg [1:0] op;

wire [7:0] result;

alu uut (
    .clk(clk),
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    clk = 0;

    a = 10;
    b = 5;
    op = 2'b00;

    #10;

    a = 10;
    b = 5;
    op = 2'b01;

    #10;

    a = 10;
    b = 5;
    op = 2'b10;

    #10;

    a = 10;
    b = 5;
    op = 2'b11;

    #10;

    $finish;

end

endmodule