`timescale 1ns / 1ps

module sign_extend(
    input [19:0] imm,
    input [1:0] imm_sel,
    output [31:0] out
    );
    
    //Jal is 20-bit immediate rest are 12 bit immediate
    assign out = &imm_sel ? {{12{imm[19]}},imm[19:0]} : {{20{imm[11]}},imm[11:0]};
   
endmodule
