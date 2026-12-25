`timescale 1ns / 1ps

module data_mem(
    input clk,
    input [31:0] address,
    input [31:0] write_data,
    input mem_write,
    input mem_read,
    output [31:0] xread_data
    );
    
    reg [31:0] read_data;
    assign xread_data = read_data;
    
    reg [7:0] data_memory [99:0];
    
    //Writing data only when MemWrite is enabled. Don't need enable for reading data    
    always @(posedge clk)begin
        if(!address[1:0])begin
            //Little Endian Architecture
            if(mem_write) {data_memory[address+3],data_memory[address+2],data_memory[address+1],data_memory[address]} <= write_data;
        end 
    end
    // !address[1:0] = So that the data is only written or read at byte addressible locations
    always @(negedge clk)begin
        if(!address[1:0])begin
            //Little Endian Architecture
            if(mem_read) read_data <= {data_memory[address+3],data_memory[address+2],data_memory[address+1],data_memory[address]};
        end 
    end
endmodule
