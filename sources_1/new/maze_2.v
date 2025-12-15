`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/20/2025 04:35:49 PM
// Design Name: 
// Module Name: maze_1
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module maze_2(
    output wire [3*15*20-1:0] maze_flat

    );
    
    parameter [2:0]
        WALL = 3'b000,
        PATH = 3'b001,
        SPIKE = 3'b010,
        COIN = 3'b011,
        EXIT = 3'b100,
        EXTRA = 3'b101;
        
    reg [2:0] maze_2[14:0][19:0]; // 20 cols x 15 rows

    initial begin
        maze_2[0][0] =  WALL;
        maze_2[0][1] =  WALL;
        maze_2[0][2] =  WALL;
        maze_2[0][3] =  WALL;
        maze_2[0][4] =  WALL;
        maze_2[0][5] =  WALL;
        maze_2[0][6] =  WALL;
        maze_2[0][7] =  WALL;
        maze_2[0][8] =  WALL;
        maze_2[0][9] =  WALL;
        maze_2[0][10] = WALL;
        maze_2[0][11] = WALL;
        maze_2[0][12] = WALL;
        maze_2[0][13] = WALL;
        maze_2[0][14] = WALL;
        maze_2[0][15] = WALL;
        maze_2[0][16] = WALL;
        maze_2[0][17] = WALL;
        maze_2[0][18] = WALL;
        maze_2[0][19] = WALL;
        
        maze_2[1][0] =  WALL;
        maze_2[1][1] =  WALL;
        maze_2[1][2] =  WALL;
        maze_2[1][3] =  WALL;
        maze_2[1][4] =  PATH;
        maze_2[1][5] =  PATH;
        maze_2[1][6] =  PATH;
        maze_2[1][7] =  COIN;
        maze_2[1][8] =  PATH;
        maze_2[1][9] =  COIN;
        maze_2[1][10] = PATH;
        maze_2[1][11] = COIN;
        maze_2[1][12] = PATH;
        maze_2[1][13] = PATH;
        maze_2[1][14] = PATH;
        maze_2[1][15] = PATH;
        maze_2[1][16] = PATH;
        maze_2[1][17] = PATH;
        maze_2[1][18] = PATH;
        maze_2[1][19] = SPIKE;
        
        maze_2[2][0] =  WALL;
        maze_2[2][1] =  WALL;
        maze_2[2][2] =  WALL;
        maze_2[2][3] =  WALL;
        maze_2[2][4] =  PATH;
        maze_2[2][5] =  PATH;
        maze_2[2][6] =  PATH;
        maze_2[2][7] =  PATH;
        maze_2[2][8] =  PATH;
        maze_2[2][9] =  PATH;
        maze_2[2][10] = PATH;
        maze_2[2][11] = PATH;
        maze_2[2][12] = PATH;
        maze_2[2][13] = PATH;
        maze_2[2][14] = PATH;
        maze_2[2][15] = PATH;
        maze_2[2][16] = PATH;
        maze_2[2][17] = PATH;
        maze_2[2][18] = PATH;
        maze_2[2][19] = WALL;
        
        maze_2[3][0] =  WALL;
        maze_2[3][1] =  WALL;
        maze_2[3][2] =  WALL;
        maze_2[3][3] =  WALL;
        maze_2[3][4] =  PATH;
        maze_2[3][5] =  PATH;
        maze_2[3][6] =  PATH;
        maze_2[3][7] =  PATH;
        maze_2[3][8] =  PATH;
        maze_2[3][9] =  PATH;
        maze_2[3][10] = PATH;
        maze_2[3][11] = PATH;
        maze_2[3][12] = PATH;
        maze_2[3][13] = PATH;
        maze_2[3][14] = PATH;
        maze_2[3][15] = PATH;
        maze_2[3][16] = PATH;
        maze_2[3][17] = PATH;
        maze_2[3][18] = PATH;
        maze_2[3][19] = WALL;
        
        maze_2[4][0] =  WALL;
        maze_2[4][1] =  WALL;
        maze_2[4][2] =  WALL;
        maze_2[4][3] =  WALL;
        maze_2[4][4] =  PATH;
        maze_2[4][5] =  PATH;
        maze_2[4][6] =  PATH;
        maze_2[4][7] =  PATH;
        maze_2[4][8] =  PATH;
        maze_2[4][9] =  PATH;
        maze_2[4][10] = PATH;
        maze_2[4][11] = PATH;
        maze_2[4][12] = PATH;
        maze_2[4][13] = PATH;
        maze_2[4][14] = PATH;
        maze_2[4][15] = PATH;
        maze_2[4][16] = PATH;
        maze_2[4][17] = PATH;
        maze_2[4][18] = PATH;
        maze_2[4][19] = WALL;
        
        maze_2[5][0] =  WALL;
        maze_2[5][1] =  WALL;
        maze_2[5][2] =  WALL;
        maze_2[5][3] =  WALL;
        maze_2[5][4] =  WALL;
        maze_2[5][5] =  WALL;
        maze_2[5][6] =  WALL;
        maze_2[5][7] =  WALL;
        maze_2[5][8] =  WALL;
        maze_2[5][9] =  WALL;
        maze_2[5][10] = WALL;
        maze_2[5][11] = WALL;
        maze_2[5][12] = WALL;
        maze_2[5][13] = WALL;
        maze_2[5][14] = WALL;
        maze_2[5][15] = WALL;
        maze_2[5][16] = WALL;
        maze_2[5][17] = WALL;
        maze_2[5][18] = COIN;
        maze_2[5][19] = WALL;
        
        maze_2[6][0] =  WALL;
        maze_2[6][1] =  WALL;
        maze_2[6][2] =  WALL;
        maze_2[6][3] =  WALL;
        maze_2[6][4] =  EXIT;
        maze_2[6][5] =  PATH;
        maze_2[6][6] =  SPIKE;
        maze_2[6][7] =  PATH;
        maze_2[6][8] =  PATH;
        maze_2[6][9] =  PATH;
        maze_2[6][10] = PATH;
        maze_2[6][11] = PATH;
        maze_2[6][12] = PATH;
        maze_2[6][13] = PATH;
        maze_2[6][14] = PATH;
        maze_2[6][15] = PATH;
        maze_2[6][16] = PATH;
        maze_2[6][17] = WALL;
        maze_2[6][18] = PATH;
        maze_2[6][19] = WALL;
        
        maze_2[7][0] =  WALL;
        maze_2[7][1] =  WALL;
        maze_2[7][2] =  WALL;
        maze_2[7][3] =  WALL;
        maze_2[7][4] =  PATH;
        maze_2[7][5] =  PATH;
        maze_2[7][6] =  PATH;
        maze_2[7][7] =  PATH;
        maze_2[7][8] =  PATH;
        maze_2[7][9] =  PATH;
        maze_2[7][10] = PATH;
        maze_2[7][11] = PATH;
        maze_2[7][12] = PATH;
        maze_2[7][13] = PATH;
        maze_2[7][14] = PATH;
        maze_2[7][15] = PATH;
        maze_2[7][16] = PATH;
        maze_2[7][17] = WALL;
        maze_2[7][18] = PATH;
        maze_2[7][19] = WALL;
        
        maze_2[8][0] =  WALL;
        maze_2[8][1] =  WALL;
        maze_2[8][2] =  WALL;
        maze_2[8][3] =  WALL;
        maze_2[8][4] =  PATH;
        maze_2[8][5] =  PATH;
        maze_2[8][6] =  PATH;
        maze_2[8][7] =  PATH;
        maze_2[8][8] =  PATH;
        maze_2[8][9] =  PATH;
        maze_2[8][10] = PATH;
        maze_2[8][11] = PATH;
        maze_2[8][12] = PATH;
        maze_2[8][13] = PATH;
        maze_2[8][14] = PATH;
        maze_2[8][15] = PATH;
        maze_2[8][16] = PATH;
        maze_2[8][17] = WALL;
        maze_2[8][18] = PATH;
        maze_2[8][19] = WALL;
        
        maze_2[9][0] =  WALL;
        maze_2[9][1] =  WALL;
        maze_2[9][2] =  WALL;
        maze_2[9][3] =  WALL;
        maze_2[9][4] =  PATH;
        maze_2[9][5] =  PATH;
        maze_2[9][6] =  PATH;
        maze_2[9][7] =  PATH;
        maze_2[9][8] =  PATH;
        maze_2[9][9] =  PATH;
        maze_2[9][10] = PATH;
        maze_2[9][11] = PATH;
        maze_2[9][12] = PATH;
        maze_2[9][13] = PATH;
        maze_2[9][14] = PATH;
        maze_2[9][15] = PATH;
        maze_2[9][16] = PATH;
        maze_2[9][17] = WALL;
        maze_2[9][18] = PATH;
        maze_2[9][19] = WALL;
        
        maze_2[10][0] =  WALL;
        maze_2[10][1] =  WALL;
        maze_2[10][2] =  WALL;
        maze_2[10][3] =  WALL;
        maze_2[10][4] =  PATH;
        maze_2[10][5] =  PATH;
        maze_2[10][6] =  PATH;
        maze_2[10][7] =  PATH;
        maze_2[10][8] =  PATH;
        maze_2[10][9] =  PATH;
        maze_2[10][10] = PATH;
        maze_2[10][11] = PATH;
        maze_2[10][12] = PATH;
        maze_2[10][13] = PATH;
        maze_2[10][14] = PATH;
        maze_2[10][15] = PATH;
        maze_2[10][16] = PATH;
        maze_2[10][17] = WALL;
        maze_2[10][18] = PATH;
        maze_2[10][19] = WALL;
        
        maze_2[11][0] =  WALL;
        maze_2[11][1] =  WALL;
        maze_2[11][2] =  WALL;
        maze_2[11][3] =  WALL;
        maze_2[11][4] =  PATH;
        maze_2[11][5] =  PATH;
        maze_2[11][6] =  PATH;
        maze_2[11][7] =  PATH;
        maze_2[11][8] =  PATH;
        maze_2[11][9] =  PATH;
        maze_2[11][10] = PATH;
        maze_2[11][11] = PATH;
        maze_2[11][12] = PATH;
        maze_2[11][13] = PATH;
        maze_2[11][14] = PATH;
        maze_2[11][15] = WALL;
        maze_2[11][16] = WALL;
        maze_2[11][17] = WALL;
        maze_2[11][18] = PATH;
        maze_2[11][19] = WALL;
        
        maze_2[12][0] = WALL;
        maze_2[12][1] = WALL;
        maze_2[12][2] = WALL;
        maze_2[12][3] = WALL;
        maze_2[12][4] = PATH;
        maze_2[12][5] = PATH;
        maze_2[12][6] = PATH;
        maze_2[12][7] = PATH;
        maze_2[12][8] = PATH;
        maze_2[12][9] = PATH;
        maze_2[12][10] = PATH;
        maze_2[12][11] = WALL;
        maze_2[12][12] = PATH;
        maze_2[12][13] = PATH;
        maze_2[12][14] = PATH;
        maze_2[12][15] = PATH;
        maze_2[12][16] = PATH;
        maze_2[12][17] = PATH;
        maze_2[12][18] = PATH;
        maze_2[12][19] = WALL;
        
        maze_2[13][0] = WALL;
        maze_2[13][1] = WALL;
        maze_2[13][2] = WALL;
        maze_2[13][3] = WALL;
        maze_2[13][4] = PATH;
        maze_2[13][5] = PATH;
        maze_2[13][6] = COIN;
        maze_2[13][7] = PATH;
        maze_2[13][8] = COIN;
        maze_2[13][9] = PATH;
        maze_2[13][10] = PATH;
        maze_2[13][11] = WALL;
        maze_2[13][12] = PATH;
        maze_2[13][13] = PATH;
        maze_2[13][14] = PATH;
        maze_2[13][15] = PATH;
        maze_2[13][16] = COIN;
        maze_2[13][17] = PATH;
        maze_2[13][18] = PATH;
        maze_2[13][19] = WALL;
        
        maze_2[14][0] = WALL;
        maze_2[14][1] = WALL;
        maze_2[14][2] = WALL;
        maze_2[14][3] = WALL;
        maze_2[14][4] = WALL;
        maze_2[14][5] = WALL;
        maze_2[14][6] = WALL;
        maze_2[14][7] = WALL;
        maze_2[14][8] = WALL;
        maze_2[14][9] = WALL;
        maze_2[14][10] = WALL;
        maze_2[14][11] = WALL;
        maze_2[14][12] = WALL;
        maze_2[14][13] = WALL;
        maze_2[14][14] = WALL;
        maze_2[14][15] = WALL;
        maze_2[14][16] = WALL;
        maze_2[14][17] = WALL;
        maze_2[14][18] = WALL;
        maze_2[14][19] = WALL;
        
    end
    
    genvar i, j;
    generate
        for (i = 0; i < 15; i = i + 1) begin : row
            for (j = 0; j < 20; j = j + 1) begin : col
                assign maze_flat[(i*20 + j)*3 +: 3] = maze_2[i][j];
            end
        end
    endgenerate
    
endmodule
