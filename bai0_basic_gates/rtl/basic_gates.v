module basic_gates ( 
    input wire a,
    input wire b,
    output wire Y_and,
    output wire Y_or,
    output wire Y_nand,
    output wire Y_nor,
    output wire Y_xor,
    output wire Y_xnor
);
assign Y_and = a&b;
assign Y_or = a|b;
assign Y_nand = ~(a&b);
assign Y_nor = ~(a|b);
assign Y_xor = ((~a)&b)|(a&(~b));
assign Y_xnor = (a&b)|((~a)&(~b));
endmodule