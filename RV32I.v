`timescale 1ns / 1ps

module RV32I(
    input clk,
    input rst
    );
    
    wire [4:0] alu_cntrl;
    wire [2:0] func3;
    wire [6:0] func7;
    wire [1:0] alu_op, imm_sel;
    wire [6:0] opcode;
    wire reg_write,mem_write,mem_read,mem_to_reg,alu_src,branch,return_write,jalr_sel,pc_en;
    
    alu_control R0(func3,func7,alu_op,alu_cntrl);
    main_control R1(opcode,reg_write,mem_write,mem_read,mem_to_reg,alu_src,branch,return_write,jalr_sel,pc_en,alu_op,imm_sel);
    Datapath R2(clk,rst,jalr_sel,alu_src,alu_cntrl,mem_write,mem_read,mem_to_reg,imm_sel,branch,return_write,pc_en,reg_write,opcode,func3,func7);
    
endmodule
