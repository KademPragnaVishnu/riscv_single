`timescale 1ns / 1ps

module alu_control(
    input [2:0] func3,
    input [6:0] func7,
    input [1:0] alu_op,
    output [4:0] xalu_cntrl
    );
    
    reg [4:0] alu_cntrl;
    
    always @(*)begin
        case(alu_op)
            2'b00: alu_cntrl = 5'b0_0_000;//lw,sw type:add
            2'b01: alu_cntrl = 5'b1_0_000;//beq:sub
            2'b10: alu_cntrl = {func7[5],func7[0],func3[2:0]};//R-type
            2'b11: begin
                        case(func3)
                            0: alu_cntrl = 5'b0_0_000;//addi
                            4: alu_cntrl = 5'b0_0_100;//xori
                            6: alu_cntrl = 5'b0_0_110;//ori
                            7: alu_cntrl = 5'b0_0_111;//andi
                            1: alu_cntrl = 5'b0_0_001;//slli
                            5: alu_cntrl = func7[6] ? 5'b1_0_101:5'b0_0_101;//srai:srli
                            2: alu_cntrl = 5'b0_0_010;//slti
                            3: alu_cntrl = 5'b0_0_011;//sltiu
                        endcase
                   end
        endcase        
    end
    
    assign xalu_cntrl = alu_cntrl;
    
endmodule
        
