`timescale 1ns / 1ps

module shift_left(
    input [31:0] imm,
    output [31:0] imm_shift
    );
    
    assign imm_shift = imm << 1;
    
endmodule
