`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/29/2025 09:48:06 PM
// Design Name: 
// Module Name: game_won_one_star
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


module game_won_one_star (
    output wire [3*15*20-1:0] maze_flat

    );
    
    parameter [2:0]
        WALL = 3'b000,
        PATH = 3'b001,
        SPIKE = 3'b010,
        COIN = 3'b011,
        EXIT = 3'b100,
        EXTRA = 3'b101;
    
    reg [2:0] maze_1[14:0][19:0]; // 20 cols x 15 rows
    
    initial begin
        maze_1[0][0] =  EXTRA;
        maze_1[0][1] =  EXTRA;
        maze_1[0][2] =  EXTRA;
        maze_1[0][3] =  EXTRA;
        maze_1[0][4] =  EXTRA;
        maze_1[0][5] =  EXTRA;
        maze_1[0][6] =  EXTRA;
        maze_1[0][7] =  EXTRA;
        maze_1[0][8] =  EXTRA;
        maze_1[0][9] =  EXTRA;
        maze_1[0][10] = EXTRA;
        maze_1[0][11] = EXTRA;
        maze_1[0][12] = EXTRA;
        maze_1[0][13] = EXTRA;
        maze_1[0][14] = EXTRA;
        maze_1[0][15] = EXTRA;
        maze_1[0][16] = EXTRA;
        maze_1[0][17] = EXTRA;
        maze_1[0][18] = EXTRA;
        maze_1[0][19] = EXTRA;
        
        maze_1[1][0] =  EXTRA;
        maze_1[1][1] =  EXTRA;
        maze_1[1][2] =  EXTRA;
        maze_1[1][3] =  EXTRA;
        maze_1[1][4] =  EXTRA;
        maze_1[1][5] =  EXTRA;
        maze_1[1][6] =  EXTRA;
        maze_1[1][7] =  EXTRA;
        maze_1[1][8] =  EXTRA;
        maze_1[1][9] =  EXTRA;
        maze_1[1][10] = EXTRA;
        maze_1[1][11] = EXTRA;
        maze_1[1][12] = EXTRA;
        maze_1[1][13] = EXTRA;
        maze_1[1][14] = EXTRA;
        maze_1[1][15] = EXTRA;
        maze_1[1][16] = EXTRA;
        maze_1[1][17] = EXTRA;
        maze_1[1][18] = EXTRA;
        maze_1[1][19] = EXTRA;
        
        maze_1[2][0] =  EXTRA;
        maze_1[2][1] =  EXTRA;
        maze_1[2][2] =  EXTRA;
        maze_1[2][3] =  EXTRA;
        maze_1[2][4] =  EXTRA;
        maze_1[2][5] =  EXTRA;
        maze_1[2][6] =  EXTRA;
        maze_1[2][7] =  EXTRA;
        maze_1[2][8] =  EXTRA;
        maze_1[2][9] =  EXTRA;
        maze_1[2][10] = EXTRA;
        maze_1[2][11] = EXTRA;
        maze_1[2][12] = EXTRA;
        maze_1[2][13] = EXTRA;
        maze_1[2][14] = EXTRA;
        maze_1[2][15] = EXTRA;
        maze_1[2][16] = EXTRA;
        maze_1[2][17] = EXTRA;
        maze_1[2][18] = EXTRA;
        maze_1[2][19] = EXTRA;
        
        maze_1[3][0] =  EXTRA;
        maze_1[3][1] =  EXTRA;
        maze_1[3][2] =  EXTRA;
        maze_1[3][3] =  EXTRA;
        maze_1[3][4] =  EXTRA;
        maze_1[3][5] =  EXTRA;
        maze_1[3][6] =  EXTRA;
        maze_1[3][7] =  EXTRA;
        maze_1[3][8] =  EXTRA;
        maze_1[3][9] =  EXTRA;
        maze_1[3][10] = EXTRA;
        maze_1[3][11] = EXTRA;
        maze_1[3][12] = EXTRA;
        maze_1[3][13] = EXTRA;
        maze_1[3][14] = EXTRA;
        maze_1[3][15] = EXTRA;
        maze_1[3][16] = EXTRA;
        maze_1[3][17] = EXTRA;
        maze_1[3][18] = EXTRA;
        maze_1[3][19] = EXTRA;
        
        maze_1[4][0] =  EXTRA;
        maze_1[4][1] =  EXTRA;
        maze_1[4][2] =  EXTRA;
        maze_1[4][3] =  EXTRA;
        maze_1[4][4] =  EXTRA;
        maze_1[4][5] =  EXTRA;
        maze_1[4][6] =  EXTRA;
        maze_1[4][7] =  EXTRA;
        maze_1[4][8] =  EXTRA;
        maze_1[4][9] =  EXTRA;
        maze_1[4][10] = EXTRA;
        maze_1[4][11] = EXTRA;
        maze_1[4][12] = EXTRA;
        maze_1[4][13] = EXTRA;
        maze_1[4][14] = EXTRA;
        maze_1[4][15] = EXTRA;
        maze_1[4][16] = EXTRA;
        maze_1[4][17] = EXTRA;
        maze_1[4][18] = EXTRA;
        maze_1[4][19] = EXTRA;
        
        maze_1[5][0] =  EXTRA;
        maze_1[5][1] =  EXTRA;
        maze_1[5][2] =  EXTRA;
        maze_1[5][3] =  EXTRA;
        maze_1[5][4] =  EXTRA;
        maze_1[5][5] =  EXTRA;
        maze_1[5][6] =  EXTRA;
        maze_1[5][7] =  EXTRA;
        maze_1[5][8] =  EXTRA;
        maze_1[5][9] =  EXTRA;
        maze_1[5][10] = EXTRA;
        maze_1[5][11] = COIN;
        maze_1[5][12] = EXTRA;
        maze_1[5][13] = EXTRA;
        maze_1[5][14] = EXTRA;
        maze_1[5][15] = EXTRA;
        maze_1[5][16] = EXTRA;
        maze_1[5][17] = EXTRA;
        maze_1[5][18] = EXTRA;
        maze_1[5][19] = EXTRA;
        
        maze_1[6][0] =  EXTRA;
        maze_1[6][1] =  EXTRA;
        maze_1[6][2] =  EXTRA;
        maze_1[6][3] =  EXTRA;
        maze_1[6][4] =  EXTRA;
        maze_1[6][5] =  EXTRA;
        maze_1[6][6] =  EXTRA;
        maze_1[6][7] =  EXTRA;
        maze_1[6][8] =  EXTRA;
        maze_1[6][9] =  EXTRA;
        maze_1[6][10] = COIN;
        maze_1[6][11] = COIN;
        maze_1[6][12] = COIN;
        maze_1[6][13] = EXTRA;
        maze_1[6][14] = EXTRA;
        maze_1[6][15] = EXTRA;
        maze_1[6][16] = EXTRA;
        maze_1[6][17] = EXTRA;
        maze_1[6][18] = EXTRA;
        maze_1[6][19] = EXTRA;
        
        maze_1[7][0] =  EXTRA;
        maze_1[7][1] =  EXTRA;
        maze_1[7][2] =  EXTRA;
        maze_1[7][3] =  EXTRA;
        maze_1[7][4] =  EXTRA;
        maze_1[7][5] =  EXTRA;
        maze_1[7][6] =  EXTRA;
        maze_1[7][7] =  EXTRA;
        maze_1[7][8] =  EXTRA;
        maze_1[7][9] =  COIN;
        maze_1[7][10] = COIN;
        maze_1[7][11] = COIN;
        maze_1[7][12] = COIN;
        maze_1[7][13] = COIN;
        maze_1[7][14] = EXTRA;
        maze_1[7][15] = EXTRA;
        maze_1[7][16] = EXTRA;
        maze_1[7][17] = EXTRA;
        maze_1[7][18] = EXTRA;
        maze_1[7][19] = EXTRA;
        
        maze_1[8][0] =  EXTRA;
        maze_1[8][1] =  EXTRA;
        maze_1[8][2] =  EXTRA;
        maze_1[8][3] =  EXTRA;
        maze_1[8][4] =  EXTRA;
        maze_1[8][5] =  EXTRA;
        maze_1[8][6] =  EXTRA;
        maze_1[8][7] =  EXTRA;
        maze_1[8][8] =  EXTRA;
        maze_1[8][9] =  EXTRA;
        maze_1[8][10] = COIN;
        maze_1[8][11] = COIN;
        maze_1[8][12] = COIN;
        maze_1[8][13] = EXTRA;
        maze_1[8][14] = EXTRA;
        maze_1[8][15] = EXTRA;
        maze_1[8][16] = EXTRA;
        maze_1[8][17] = EXTRA;
        maze_1[8][18] = EXTRA;
        maze_1[8][19] = EXTRA;
        
        maze_1[9][0] =  EXTRA;
        maze_1[9][1] =  EXTRA;
        maze_1[9][2] =  EXTRA;
        maze_1[9][3] =  EXTRA;
        maze_1[9][4] =  EXTRA;
        maze_1[9][5] =  EXTRA;
        maze_1[9][6] =  EXTRA;
        maze_1[9][7] =  EXTRA;
        maze_1[9][8] =  EXTRA;
        maze_1[9][9] =  EXTRA;
        maze_1[9][10] = EXTRA;
        maze_1[9][11] = COIN;
        maze_1[9][12] = EXTRA;
        maze_1[9][13] = EXTRA;
        maze_1[9][14] = EXTRA;
        maze_1[9][15] = EXTRA;
        maze_1[9][16] = EXTRA;
        maze_1[9][17] = EXTRA;
        maze_1[9][18] = EXTRA;
        maze_1[9][19] = EXTRA;
        
        maze_1[10][0] =  EXTRA;
        maze_1[10][1] =  EXTRA;
        maze_1[10][2] =  EXTRA;
        maze_1[10][3] =  EXTRA;
        maze_1[10][4] =  EXTRA;
        maze_1[10][5] =  EXTRA;
        maze_1[10][6] =  EXTRA;
        maze_1[10][7] =  EXTRA;
        maze_1[10][8] =  EXTRA;
        maze_1[10][9] =  EXTRA;
        maze_1[10][10] = EXTRA;
        maze_1[10][11] = EXTRA;
        maze_1[10][12] = EXTRA;
        maze_1[10][13] = EXTRA;
        maze_1[10][14] = EXTRA;
        maze_1[10][15] = EXTRA;
        maze_1[10][16] = EXTRA;
        maze_1[10][17] = EXTRA;
        maze_1[10][18] = EXTRA;
        maze_1[10][19] = EXTRA;
        
        maze_1[11][0] =  EXTRA;
        maze_1[11][1] =  EXTRA;
        maze_1[11][2] =  EXTRA;
        maze_1[11][3] =  EXTRA;
        maze_1[11][4] =  EXTRA;
        maze_1[11][5] =  EXTRA;
        maze_1[11][6] =  EXTRA;
        maze_1[11][7] =  EXTRA;
        maze_1[11][8] =  EXTRA;
        maze_1[11][9] =  EXTRA;
        maze_1[11][10] = EXTRA;
        maze_1[11][11] = EXTRA;
        maze_1[11][12] = EXTRA;
        maze_1[11][13] = EXTRA;
        maze_1[11][14] = EXTRA;
        maze_1[11][15] = EXTRA;
        maze_1[11][16] = EXTRA;
        maze_1[11][17] = EXTRA;
        maze_1[11][18] = EXTRA;
        maze_1[11][19] = EXTRA;
        
        maze_1[12][0] =  EXTRA;
        maze_1[12][1] =  EXTRA;
        maze_1[12][2] =  EXTRA;
        maze_1[12][3] =  EXTRA;
        maze_1[12][4] =  EXTRA;
        maze_1[12][5] =  EXTRA;
        maze_1[12][6] =  EXTRA;
        maze_1[12][7] =  EXTRA;
        maze_1[12][8] =  EXTRA;
        maze_1[12][9] =  EXTRA;
        maze_1[12][10] = EXTRA;
        maze_1[12][11] = EXTRA;
        maze_1[12][12] = EXTRA;
        maze_1[12][13] = EXTRA;
        maze_1[12][14] = EXTRA;
        maze_1[12][15] = EXTRA;
        maze_1[12][16] = EXTRA;
        maze_1[12][17] = EXTRA;
        maze_1[12][18] = EXTRA;
        maze_1[12][19] = EXTRA;
        
        maze_1[13][0] =  EXTRA;
        maze_1[13][1] =  EXTRA;
        maze_1[13][2] =  EXTRA;
        maze_1[13][3] =  EXTRA;
        maze_1[13][4] =  EXTRA;
        maze_1[13][5] =  EXTRA;
        maze_1[13][6] =  EXTRA;
        maze_1[13][7] =  EXTRA;
        maze_1[13][8] =  EXTRA;
        maze_1[13][9] =  EXTRA;
        maze_1[13][10] = EXTRA;
        maze_1[13][11] = EXTRA;
        maze_1[13][12] = EXTRA;
        maze_1[13][13] = EXTRA;
        maze_1[13][14] = EXTRA;
        maze_1[13][15] = EXTRA;
        maze_1[13][16] = EXTRA;
        maze_1[13][17] = EXTRA;
        maze_1[13][18] = EXTRA;
        maze_1[13][19] = EXTRA;
        
        maze_1[14][0] =  EXTRA;
        maze_1[14][1] =  EXTRA;
        maze_1[14][2] =  EXTRA;
        maze_1[14][3] =  EXTRA;
        maze_1[14][4] =  EXTRA;
        maze_1[14][5] =  EXTRA;
        maze_1[14][6] =  EXTRA;
        maze_1[14][7] =  EXTRA;
        maze_1[14][8] =  EXTRA;
        maze_1[14][9] =  EXTRA;
        maze_1[14][10] = EXTRA;
        maze_1[14][11] = EXTRA;
        maze_1[14][12] = EXTRA;
        maze_1[14][13] = EXTRA;
        maze_1[14][14] = EXTRA;
        maze_1[14][15] = EXTRA;
        maze_1[14][16] = EXTRA;
        maze_1[14][17] = EXTRA;
        maze_1[14][18] = EXTRA;
        maze_1[14][19] = EXTRA;
    end

    
    genvar i, j;
        generate
            for (i = 0; i < 15; i = i + 1) begin : row
                for (j = 0; j < 20; j = j + 1) begin : col
                    assign maze_flat[(i*20 + j)*3 +: 3] = maze_1[i][j];
                end
            end
        endgenerate

endmodule