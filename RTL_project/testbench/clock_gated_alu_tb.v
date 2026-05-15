`timescale 1ns/1ps

module clock_gated_alu_tb;

reg clk;
reg enable;
reg [7:0] a;
reg [7:0] b;
reg [1:0] op;

wire [7:0] result;

clock_gated_alu uut (
    .clk(clk),
    .enable(enable),
    .a(a),
    .b(b),
    .op(op),
    .result(result)
);

always #5 clk = ~clk;

initial begin

    $dumpfile("clock_gated_alu.vcd");
    $dumpvars(0, clock_gated_alu_tb);

    clk = 0;

    enable = 1;
    a = 10;
    b = 5;
    op = 2'b00;
     #20;

    enable = 0;

    #20;

    enable = 1;
    op = 2'b01;

    #20;

    $finish;

end

endmodule