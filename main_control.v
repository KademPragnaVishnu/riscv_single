`timescale 1ns / 1ps


module main_control(
    input [6:0] opcode,
    output xreg_write,
    output xmem_write,
    output xmem_read,
    output xmem_to_reg,
    output xalu_src,
    output xbranch,
    output xreturn_write,
    output xjalr_sel,
    output xpc_en,
    output [1:0] xalu_op,
    output [1:0] ximm_sel
    );
    
// R 0110011
// I 0010011
// Branch/B 1100011
// lw 0000011
// sw 0100011
// jal 1101111
// jalr 1100111
// ecall 1110011
    reg reg_write, mem_write, mem_read, mem_to_reg, alu_src, branch, return_write, jalr_sel, pc_en;
    reg [1:0] alu_op, imm_sel;
    always @(*)begin
        case(opcode)
            7'b0110011: begin  // R-type instruction
                            reg_write = 1;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 0;
                            alu_src = 0;
                            alu_op = 2;
                            branch = 0;
                            imm_sel = 2'bxx;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 1;
                        end
            7'b0010011: begin // I-type instruction
                            reg_write = 1;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 0;
                            alu_src = 1;
                            alu_op = 3;
                            branch = 0;
                            imm_sel = 0;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 1;
                        end 
            7'b1100011: begin // Conditional instruction
                            reg_write = 0;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 1'bx;
                            alu_src = 0;
                            alu_op = 1;
                            branch = 1;
                            imm_sel = 2;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 1;
                        end  
            7'b0000011: begin // Load instruction
                            reg_write = 1;
                            mem_write = 0;
                            mem_read = 1;
                            mem_to_reg = 1;
                            alu_src = 1;
                            alu_op = 0;
                            branch = 0;
                            imm_sel = 0;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 1;
                        end  
            7'b0100011: begin // Store instruction
                            reg_write = 0;
                            mem_write = 1;
                            mem_read = 0;
                            mem_to_reg = 1'bx;
                            alu_src = 1;
                            alu_op = 0;
                            branch = 0;
                            imm_sel = 1;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 1;
                        end        
            7'b1101111: begin // jal instruction
                            reg_write = 1;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 0;
                            alu_src = 0;
                            alu_op = 1;
                            branch = 1;
                            imm_sel = 3;
                            return_write = 1;
                            jalr_sel = 0;
                            pc_en = 1;
                        end                                                            
            7'b1100111: begin // jalr instruction
                            reg_write = 1;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 0;
                            alu_src = 1;
                            alu_op = 0;
                            branch = 1;
                            imm_sel = 0;
                            return_write = 1;
                            jalr_sel = 1;
                            pc_en = 1;
                        end               
            7'b1110011: begin // ecall
                            reg_write = 0;
                            mem_write = 0;
                            mem_read = 0;
                            mem_to_reg = 0;
                            alu_src = 1'bx;
                            alu_op = 1'bx;
                            branch = 0;
                            imm_sel = 0;
                            return_write = 0;
                            jalr_sel = 0;
                            pc_en = 0;
                        end                                                                                          
        endcase
    end
    
    assign xreg_write = reg_write;
    assign xmem_write = mem_write;
    assign xmem_read = mem_read;
    assign xmem_to_reg = mem_to_reg;
    assign xalu_src = alu_src;
    assign xbranch = branch;
    assign xreturn_write = return_write;
    assign xjalr_sel = jalr_sel;
    assign xpc_en = pc_en;
    assign xalu_op = alu_op;
    assign ximm_sel = imm_sel;
    
endmodule
