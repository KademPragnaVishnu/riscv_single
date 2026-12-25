`timescale 1ns / 1ps

module reg_file(
    input clk,
    input rst,
    input reg_write,
    input [4:0] read_reg_1,
    input [4:0] read_reg_2,
    input [4:0] write_reg,
    input [31:0] write_data,
    output [31:0] xdata_1,
    output [31:0] xdata_2
    );
    
    reg [31:0] register_file [31:0];
    reg [31:0] data_1, data_2;
    integer i;
    
    assign xdata_1 = data_1;
    assign xdata_2 = data_2;
    
    always @(posedge clk)begin
        // x0 always zero
        if(reg_write && write_reg) register_file[write_reg] <= write_data;
    end
    
    always @(negedge clk)begin
        data_1 = register_file[read_reg_1];
        data_2 = register_file[read_reg_2];
    end
    
    always @(negedge rst)begin
        if(~rst)begin
            for(i=0; i<32; i=i+1)
                register_file[i] =i;
        end
    end
endmodule
