`timescale 1ns / 1ps

module Fetch_tb;
    reg clk,rst;
    wire [31:0] instn;
    reg pc_src,jalr_sel;
    wire [31:0] ra;
    reg [31:0] pc_x,jalr,imm;
    instn_fetch I0(clk,rst,pc_src,jalr_sel,jalr,imm,pc_x,ra,instn);

    initial clk = 0;
    always #1 clk = ~clk;
    
    initial begin
        pc_src = 0;
        jalr_sel = 0;
        jalr = 0;
        imm = 0;
        pc_x = 32'd0;
            
    end
    
    initial begin
        rst = 0;
        #2 rst = 1;
        #2 rst = 0;
        #40 $finish;
    end
endmodule
