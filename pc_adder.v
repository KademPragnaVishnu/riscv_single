`timescale 1ns / 1ps

module pc_adder(
    input [31:0] pc_out,
    output [31:0] pc_4
    );
    
    assign pc_4 = pc_out + 4;
    
    
endmodule
