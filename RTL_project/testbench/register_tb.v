`timescale 1ns/1ps

module register_tb;

reg clk;
reg reset;
reg [7:0] d;

wire [7:0] q;

register uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q)
);
always #5 clk = ~clk;

initial begin

    $dumpfile("register.vcd");
    $dumpvars(0, register_tb);

    clk = 0;

    reset = 1;
    d = 0;

    #10;

    reset = 0;
    d = 25;

    #10;

    d = 100;

    #10;

    d = 200;

    #10;

    $finish;

end
endmodule