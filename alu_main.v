`timescale 1ns / 1ps

module alu_main(
    input [31:0] a,
    input [31:0] b,
    input [4:0] alu_cntrl,
    output z_flag,
    output n_flag,
    output [31:0] xresult
    );
       
    //alu_control = {instn[30],instn[25],instn[14:12]}
    reg [31:0] result;
    always @(*)begin
        case(alu_cntrl)
            5'b0_0_000: result = a+b; //add
            5'b1_0_000: result = a-b; //sub
            5'b0_0_100: result = a^b; //xor
            5'b0_0_110: result = a|b; //or
            5'b0_0_111: result = a&b; //and
            5'b0_0_001: result = a<<b[4:0];//Shift Left Logical
            5'b0_0_101: result = a>>b[4:0];//Shift Right Logical
            5'b1_0_101: result = ($signed(a))>>>($signed(b));//Shift Right Arithmetic
            5'b0_0_010: result = ($signed(a) < $signed(b)) ? 1:0;//Set Less Than
            5'b0_0_011: result = (a<b) ? 1:0;//Set Less Than unsigned
            5'b0_1_000: result = a*b; //Multiply
        endcase    
    end
    
    assign z_flag = (result==32'd0) ? 1'b1 : 1'b0;
    assign n_flag = result[31];
    assign xresult = result;
    
endmodule
