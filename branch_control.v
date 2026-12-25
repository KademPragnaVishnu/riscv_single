`timescale 1ns / 1ps

module branch_control(
    input z_flag,
    input n_flag,
    input [2:0] func3,
    input branch,
    input return_write,
    output pc_src
    );
    
    reg temp;
    
    always @(*)begin
        case(func3)
            3'b000: temp = (z_flag==1) ? 1'b1 : 1'b0;//beq
            3'b001: temp = (z_flag==0) ? 1'b1 : 1'b0;//bne
            3'b100: temp = (z_flag==0) && (n_flag==1) ? 1'b1 : 1'b0;//blt = if not zero and negative is 1
            3'b101: temp = (n_flag!=1) ? 1'b1 : 1'b0;//bge = if zero and negative is 0
            default: temp = 1'b0;
        endcase
    end
    
    assign pc_src = (temp || return_write) && branch;// Branch if temp = 1 or when supposed to return to ra
    
endmodule
