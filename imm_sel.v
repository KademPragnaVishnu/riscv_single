`timescale 1ns / 1ps

module imm_sel(
    input [31:0] instn,
    input [1:0] imm_sel,
    output [31:0] imm
    );
    
    reg [19:0] temp;
        
    always @(*)begin
        case(imm_sel)
            2'b00: temp = instn[31:20]; //I-type, Jalr
            2'b01: temp = {instn[31:25], instn[11:7]}; //S-type
            2'b10: temp = {instn[31], instn[7], instn[30:25], instn[11:8]}; //B-type
            2'b11: temp = {instn[31], instn[19:12], instn[20], instn[30:21]}; // Jal 
        endcase
    end
    
    assign imm = temp;
    
endmodule
