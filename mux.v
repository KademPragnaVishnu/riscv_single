`timescale 1ns / 1ps

module mux(
    input sel,
    input [31:0] i0,
    input [31:0] i1,
    output [31:0]y
    );
    
    assign y = sel ? i1:i0;
    
endmodule
