`timescale 1ns / 1ps

module Datapath(
    input clk,
    input rst,
    input jalr_sel,
    input alu_src,
    input [4:0] alu_cntrl,
    input mem_write,
    input mem_read,
    input mem_to_reg,
    input [1:0] imm_sel,
    input branch,
    input return_write,
    input pc_en,  
    input reg_write,
    output [6:0] opcode,
    output [2:0] func3,
    output [6:0] func7    
    );
    
    
    wire [4:0] read_reg_1, read_reg_2, write_reg;
    wire [31:0] data_1, data_2;
    wire [31:0] imm, ra, instn,jalr;
    wire [31:0] alu_operand2, alu_result;
    wire [31:0] address, r_write_data, d_write_data, read_data;
    wire [31:0] return_write_0;
    wire z_flag,n_flag;
    wire pc_src;
    wire clk_en,enable;
    
    instn_fetch D0(clk,rst,pc_src,jalr_sel,jalr,imm,ra,instn);
    reg_file D1(clk,rst,reg_write,read_reg_1,read_reg_2,write_reg,r_write_data,data_1,data_2);
    mux D2(alu_src,data_2,imm,alu_operand2);
    alu_main D3(data_1,alu_operand2,alu_cntrl,z_flag,n_flag,alu_result);  
    
    data_mem D4(clk,address,d_write_data,mem_write,mem_read,read_data);
    mux D5(mem_to_reg,alu_result,read_data,return_write_0);
    
    imm_gen D6(instn,imm_sel,imm);
    branch_control D7(z_flag,n_flag,func3,branch,return_write,pc_src);
    
    data_mem_en D8(clk,mem_write,enable);
    mux D9(return_write,return_write_0,ra,r_write_data);
    
    and D10(clk_en,clk,pc_en);    
      
    assign jalr = alu_result;
    assign address = alu_result;
    assign d_write_data = data_2;
    assign func3 = instn[14:12];
    assign opcode = instn[6:0];
    assign read_reg_1 = instn[19:15];
    assign read_reg_2 = instn[24:20];
    assign write_reg = instn[11:7];
    assign func7 = instn[31:25];
    
    
endmodule
