`timescale 1ns / 1ps


module imm_gen(
    input [31:0] instn,
    input [1:0] imm_sel,
    output [31:0] imm
    );
    
    wire [19:0] imm_sel_out;
    
    imm_sel G0(instn,imm_sel,imm_sel_out);
    sign_extend G1(imm_sel_out,imm_sel,imm);
    
endmodule
