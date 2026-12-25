`timescale 1ns / 1ps

module instn_fetch(
    input clk,
    input rst,
    input pc_src,
    input jalr_sel,
    input [31:0] jalr,
    input [31:0] imm,
    output [31:0] ra,
    output [31:0] instn    
    );
    
    wire [31:0] pc_in,pc_out,pc_4,pc_x,pc_s,imm_shift,offset;
    
    prog_counter I0(clk,rst,pc_in,pc_out);
    pc_adder I1(pc_out, pc_4);    
    instn_mem I2(rst,pc_out,instn);
    shift_left I3(imm,imm_shift);    
    adder I4(pc_out,imm_shift,pc_s);
    mux I5(pc_src,pc_4,pc_x,pc_in); //PCsrc Mux
    mux I6(jalr_sel,pc_s,jalr,pc_x);//jal Mux
    
    assign ra = pc_4;//Return address for jalr

    
    
endmodule
