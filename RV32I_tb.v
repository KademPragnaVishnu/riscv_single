`timescale 1ns / 1ps

module RV32I_tb(    );

    reg clk, rst;
    RV32I R0(clk,rst);
    
    initial begin
        clk = 0;
        rst = 1;
        #1 rst = 0;
        #1 rst = 1;
    end
    
    always begin
        clk = ~clk;
        #2;
    end
    
    initial begin        
        #100 $finish;
    end
endmodule
