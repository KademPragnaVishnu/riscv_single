`timescale 1ns / 1ps

module prog_counter(
    input clk,
    input rst,
    input [31:0] pc_in,
    output [31:0] xpc_out
    );
    
    reg [31:0] pc_out;
    
    always @(posedge clk or negedge rst)begin
        if(!rst) pc_out= {32{1'b0}};
        else pc_out=pc_in;
    end
    assign xpc_out = pc_out;
endmodule