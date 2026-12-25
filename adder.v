`timescale 1ns / 1ps

module adder(
    input [31:0] pc_out,
    input [31:0] offset,
    output [31:0] adder_out    
    );
    
    assign adder_out = pc_out + offset;
    
endmodule
