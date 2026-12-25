`timescale 1ns / 1ps

module data_mem_en(
    input clk,
    input mem_write,
    output enable
    );
    
    reg temp;
    
    always @(clk)begin
        //Writing data at clk=0, so that read,write won't overlap.
        temp = mem_write && ~clk ? 1'b1:1'b0;
    end
    
    assign enable = temp;
    
endmodule
