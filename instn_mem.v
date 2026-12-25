`timescale 1ns / 1ps

    module instn_mem(
    input rst,
    input [31:0] address, 
    output [31:0] instn
    );
    
    reg [7:0] inst_mem [67:0];
    
        
    assign instn = !address[1:0] ? {inst_mem[address+3],inst_mem[address+2],inst_mem[address+1],inst_mem[address]} : {32{1'bx}};
    
    always @(rst)begin
        if(!rst)begin
            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00C00193;//addi x3 x0 12
            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h00400093;//addi x1 x0 4
            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h00200113;//addi x2 x0 2
            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h0020D663;//Lx: bge x1,x2,L1
            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'hFFA00213;//addi x4 x0 -6
            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h00009663;//bne x1,x0,L2	
            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'h00110113;//L1: addi x2,x2,1
            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'h000182E7;//jalr x5 x3 0
            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'h00000000;//L2:
            {inst_mem[36+3],inst_mem[36+2],inst_mem[36+1],inst_mem[36]} = 32'h00000000;//
            {inst_mem[40+3],inst_mem[40+2],inst_mem[40+1],inst_mem[40]} = 32'h00000000;//
            {inst_mem[44+3],inst_mem[44+2],inst_mem[44+1],inst_mem[44]} = 32'h00000000;//
            {inst_mem[48+3],inst_mem[48+2],inst_mem[48+1],inst_mem[48]} = 32'h00000000;//
            {inst_mem[52+3],inst_mem[52+2],inst_mem[52+1],inst_mem[52]} = 32'h00000000;
            {inst_mem[56+3],inst_mem[56+2],inst_mem[56+1],inst_mem[56]} = 32'h00000000;
            {inst_mem[60+3],inst_mem[60+2],inst_mem[60+1],inst_mem[60]} = 32'h00000000;
            {inst_mem[64+3],inst_mem[64+2],inst_mem[64+1],inst_mem[64]} = 32'h00000000;
            
       end
    end    
endmodule

//---------------------------------------------R-Type-----------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00500093;//addi x1 x0 5	
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h00200113;//addi x2 x0 2
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'hFFA00193;//addi x3 x0 -6
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h00208233;//add x4 x1 x2
//            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'h40308233;//sub x4 x1 x3	
//            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h0020C233;//xor x4 x1 x2
//            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'h0020E233;//or x4 x1 x2	
//            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'h0020F233;//and x4 x1 x2
//            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'h00209233;//sll x4 x1 x2	
//            {inst_mem[36+3],inst_mem[36+2],inst_mem[36+1],inst_mem[36]} = 32'h0020D233;//srl x4 x1 x2
//            {inst_mem[40+3],inst_mem[40+2],inst_mem[40+1],inst_mem[40]} = 32'h4021D233;//sra x4 x3 x2
//            {inst_mem[44+3],inst_mem[44+2],inst_mem[44+1],inst_mem[44]} = 32'h0011A2B3;//slt x5 x3 x1
//            {inst_mem[48+3],inst_mem[48+2],inst_mem[48+1],inst_mem[48]} = 32'h0011B2B3;//sltu x5 x3 x1

//---------------------------------------------I-Type-----------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00500093;//addi x1 x0 5	
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h0050C113;//xori x2 x1 5	
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h0020E193;//ori x3 x1 2	
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h0060F213;//andi x4 x1 6	
//            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'h00209293;//slli x5 x1 2	
//            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h0022D313;//srli x6 x5 2	
//            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'hFF800393;//addi x7 x0 -8	
//            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'h4023D413;//srai x8 x7 2	
//            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'h0093A493;//slti x9 x7 9	
//            {inst_mem[36+3],inst_mem[36+2],inst_mem[36+1],inst_mem[36]} = 32'h0093B513;//sltiu x10 x7 9	

//---------------------------------------------B-Type-----------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00200213;//addi x4 x0 2	
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'hFFF20213;//L2: addi x4 x4 -1	
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h00020E63;//beq x4 x0 28	
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h00500093;//addi x1 x0 5	
//            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'h00600113;//addi x2 x0 6	
//            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h00800193;//addi x3 x0 8	
//            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'h00108093;//L1: addi x1 x1 1	
//            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'hFE11DEE3;//bge x3 x1 -4	
//            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'hFE11C2E3;//blt x3 x1 -28	

//---------------------------------------------Load/Store--------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00700093;//addi x4 x0 2	
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h00400113;//addi x4 x4 -1	
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h00112223;//beq x4 x0 28	
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h00412183;//addi x1 x0 5

//------------------------------------------------jal------------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'h00C00193;//addi x3 x0 12
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h00400093;//addi x1 x0 4
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h00200113;//addi x2 x0 2
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h0020D663;//Lx: bge x1,x2,L1
//            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'hFFA00213;//addi x4 x0 -6
//            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h00009663;//bne x1,x0,L2	
//            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'h00110113;//L1: addi x2,x2,1
//            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'h000182E7;//jalr x5 x3 0
//            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'h00000000;//L2:

//------------------------------------------------jalr-----------------------------------------------------
//            {inst_mem[0+3],inst_mem[0+2],inst_mem[0+1],inst_mem[0]} = 32'hFF000193;//addi x3 x0 -16
//            {inst_mem[4+3],inst_mem[4+2],inst_mem[4+1],inst_mem[4]} = 32'h00400093;//addi x1 x0 4
//            {inst_mem[8+3],inst_mem[8+2],inst_mem[8+1],inst_mem[8]} = 32'h00200113;//addi x2 x0 2
//            {inst_mem[12+3],inst_mem[12+2],inst_mem[12+1],inst_mem[12]} = 32'h0020D663;//Lx: bge x1,x2,L1
//            {inst_mem[16+3],inst_mem[16+2],inst_mem[16+1],inst_mem[16]} = 32'hFFA00213;//addi x4 x0 -6
//            {inst_mem[20+3],inst_mem[20+2],inst_mem[20+1],inst_mem[20]} = 32'h00009663;//bne x1,x0,L2	
//            {inst_mem[24+3],inst_mem[24+2],inst_mem[24+1],inst_mem[24]} = 32'h00110113;//L1: addi x2,x2,1
//            {inst_mem[28+3],inst_mem[28+2],inst_mem[28+1],inst_mem[28]} = 32'h000182E7;//jalr x5 x3 0
//            {inst_mem[32+3],inst_mem[32+2],inst_mem[32+1],inst_mem[32]} = 32'h00000000;//L2:

//----------------------------------------------ecall------------------------------------------------------