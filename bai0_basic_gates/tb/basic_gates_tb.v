`timescale 1ns / 1ps

module basic_gates_tb;
    reg a;
    reg b;
    wire Y_and, Y_or, Y_nand, Y_nor, Y_xor, Y_xnor;

    // Nối dây mạch thiết kế vào bàn đo
    basic_gates dut (
        .a      (a),
        .b      (b),
        .Y_and  (Y_and),
        .Y_or   (Y_or),
        .Y_nand (Y_nand),
        .Y_nor  (Y_nor),
        .Y_xor  (Y_xor),
        .Y_xnor (Y_xnor)
    );

    initial begin
        $dumpfile("sim/gates.vcd");
        $dumpvars(0, basic_gates_tb);

        $monitor("t=%0t ns | a=%b b=%b | AND=%b OR=%b NAND=%b NOR=%b XOR=%b XNOR=%b",
                 $time, a, b, Y_and, Y_or, Y_nand, Y_nor, Y_xor, Y_xnor);

        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        $finish;
    end
endmodule