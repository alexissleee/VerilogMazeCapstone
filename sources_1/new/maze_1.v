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


module maze_1(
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
        maze_1[0][0] =  WALL;
        maze_1[0][1] =  WALL;
        maze_1[0][2] =  WALL;
        maze_1[0][3] =  WALL;
        maze_1[0][4] =  WALL;
        maze_1[0][5] =  WALL;
        maze_1[0][6] =  WALL;
        maze_1[0][7] =  WALL;
        maze_1[0][8] =  WALL;
        maze_1[0][9] =  WALL;
        maze_1[0][10] = WALL;
        maze_1[0][11] = WALL;
        maze_1[0][12] = WALL;
        maze_1[0][13] = WALL;
        maze_1[0][14] = WALL;
        maze_1[0][15] = WALL;
        maze_1[0][16] = WALL;
        maze_1[0][17] = WALL;
        maze_1[0][18] = WALL;
        maze_1[0][19] = WALL;
    
        maze_1[1][0] =  WALL;
        maze_1[1][1] =  WALL;
        maze_1[1][2] =  WALL;
        maze_1[1][3] =  WALL;
        maze_1[1][4] =  PATH;
        maze_1[1][5] =  PATH;
        maze_1[1][6] =  PATH;
        maze_1[1][7] =  PATH;
        maze_1[1][8] =  COIN;
        maze_1[1][9] =  PATH;
        maze_1[1][10] = PATH;
        maze_1[1][11] = COIN;
        maze_1[1][12] = PATH;
        maze_1[1][13] = PATH;
        maze_1[1][14] = PATH;
        maze_1[1][15] = PATH;
        maze_1[1][16] = PATH;
        maze_1[1][17] = PATH;
        maze_1[1][18] = PATH;
        maze_1[1][19] = WALL;
    
        maze_1[2][0] =  WALL;
        maze_1[2][1] =  WALL;
        maze_1[2][2] =  WALL;
        maze_1[2][3] =  WALL;
        maze_1[2][4] =  PATH;
        maze_1[2][5] =  PATH;
        maze_1[2][6] =  PATH;
        maze_1[2][7] =  PATH;
        maze_1[2][8] =  PATH;
        maze_1[2][9] =  PATH;
        maze_1[2][10] = PATH;
        maze_1[2][11] = PATH;
        maze_1[2][12] = PATH;
        maze_1[2][13] = PATH;
        maze_1[2][14] = PATH;
        maze_1[2][15] = PATH;
        maze_1[2][16] = PATH;
        maze_1[2][17] = PATH;
        maze_1[2][18] = COIN;
        maze_1[2][19] = WALL;
    
        maze_1[3][0] =  WALL;
        maze_1[3][1] =  WALL;
        maze_1[3][2] =  WALL;
        maze_1[3][3] =  WALL;
        maze_1[3][4] =  COIN;
        maze_1[3][5] =  PATH;
        maze_1[3][6] =  PATH;
        maze_1[3][7] =  PATH;
        maze_1[3][8] =  PATH;
        maze_1[3][9] =  PATH;
        maze_1[3][10] = PATH;
        maze_1[3][11] = PATH;
        maze_1[3][12] = PATH;
        maze_1[3][13] = PATH;
        maze_1[3][14] = PATH;
        maze_1[3][15] = PATH;
        maze_1[3][16] = PATH;
        maze_1[3][17] = PATH;
        maze_1[3][18] = PATH;
        maze_1[3][19] = WALL;
    
        maze_1[4][0] =  WALL;
        maze_1[4][1] =  WALL;
        maze_1[4][2] =  WALL;
        maze_1[4][3] =  WALL;
        maze_1[4][4] =  PATH;
        maze_1[4][5] =  PATH;
        maze_1[4][6] =  PATH;
        maze_1[4][7] =  PATH;
        maze_1[4][8] =  PATH;
        maze_1[4][9] =  PATH;
        maze_1[4][10] = PATH;
        maze_1[4][11] = PATH;
        maze_1[4][12] = PATH;
        maze_1[4][13] = PATH;
        maze_1[4][14] = PATH;
        maze_1[4][15] = PATH;
        maze_1[4][16] = PATH;
        maze_1[4][17] = PATH;
        maze_1[4][18] = PATH;
        maze_1[4][19] = WALL;
    
        maze_1[5][0] =  WALL;
        maze_1[5][1] =  WALL;
        maze_1[5][2] =  WALL;
        maze_1[5][3] =  WALL;
        maze_1[5][4] =  COIN;
        maze_1[5][5] =  PATH;
        maze_1[5][6] =  PATH;
        maze_1[5][7] =  PATH;
        maze_1[5][8] =  PATH;
        maze_1[5][9] =  PATH;
        maze_1[5][10] = PATH;
        maze_1[5][11] = PATH;
        maze_1[5][12] = PATH;
        maze_1[5][13] = PATH;
        maze_1[5][14] = PATH;
        maze_1[5][15] = PATH;
        maze_1[5][16] = PATH;
        maze_1[5][17] = PATH;
        maze_1[5][18] = PATH;
        maze_1[5][19] = WALL;
    
        maze_1[6][0] =  WALL;
        maze_1[6][1] =  WALL;
        maze_1[6][2] =  WALL;
        maze_1[6][3] =  WALL;
        maze_1[6][4] =  COIN;
        maze_1[6][5] =  PATH;
        maze_1[6][6] =  PATH;
        maze_1[6][7] =  PATH;
        maze_1[6][8] =  PATH;
        maze_1[6][9] =  PATH;
        maze_1[6][10] = PATH;
        maze_1[6][11] = PATH;
        maze_1[6][12] = PATH;
        maze_1[6][13] = PATH;
        maze_1[6][14] = PATH;
        maze_1[6][15] = PATH;
        maze_1[6][16] = PATH;
        maze_1[6][17] = PATH;
        maze_1[6][18] = PATH;
        maze_1[6][19] = WALL;
    
        maze_1[7][0] =  WALL;
        maze_1[7][1] =  WALL;
        maze_1[7][2] =  WALL;
        maze_1[7][3] =  WALL;
        maze_1[7][4] =  PATH;
        maze_1[7][5] =  PATH;
        maze_1[7][6] =  PATH;
        maze_1[7][7] =  PATH;
        maze_1[7][8] =  PATH;
        maze_1[7][9] =  PATH;
        maze_1[7][10] = PATH;
        maze_1[7][11] = PATH;
        maze_1[7][12] = PATH;
        maze_1[7][13] = PATH;
        maze_1[7][14] = PATH;
        maze_1[7][15] = PATH;
        maze_1[7][16] = PATH;
        maze_1[7][17] = PATH;
        maze_1[7][18] = COIN;
        maze_1[7][19] = WALL;
    
        maze_1[8][0] =  WALL;
        maze_1[8][1] =  WALL;
        maze_1[8][2] =  WALL;
        maze_1[8][3] =  WALL;
        maze_1[8][4] =  PATH;
        maze_1[8][5] =  PATH;
        maze_1[8][6] =  PATH;
        maze_1[8][7] =  PATH;
        maze_1[8][8] =  PATH;
        maze_1[8][9] =  PATH;
        maze_1[8][10] = PATH;
        maze_1[8][11] = PATH;
        maze_1[8][12] = PATH;
        maze_1[8][13] = PATH;
        maze_1[8][14] = PATH;
        maze_1[8][15] = PATH;
        maze_1[8][16] = PATH;
        maze_1[8][17] = PATH;
        maze_1[8][18] = PATH;
        maze_1[8][19] = WALL;
    
        maze_1[9][0] =  WALL;
        maze_1[9][1] =  WALL;
        maze_1[9][2] =  WALL;
        maze_1[9][3] =  WALL;
        maze_1[9][4] =  PATH;
        maze_1[9][5] =  PATH;
        maze_1[9][6] =  PATH;
        maze_1[9][7] =  PATH;
        maze_1[9][8] =  PATH;
        maze_1[9][9] =  PATH;
        maze_1[9][10] = PATH;
        maze_1[9][11] = PATH;
        maze_1[9][12] = PATH;
        maze_1[9][13] = PATH;
        maze_1[9][14] = PATH;
        maze_1[9][15] = PATH;
        maze_1[9][16] = PATH;
        maze_1[9][17] = PATH;
        maze_1[9][18] = PATH;
        maze_1[9][19] = WALL;
    
        maze_1[10][0] =  WALL;
        maze_1[10][1] =  WALL;
        maze_1[10][2] =  WALL;
        maze_1[10][3] =  WALL;
        maze_1[10][4] =  PATH;
        maze_1[10][5] =  PATH;
        maze_1[10][6] =  PATH;
        maze_1[10][7] =  PATH;
        maze_1[10][8] =  PATH;
        maze_1[10][9] =  PATH;
        maze_1[10][10] = PATH;
        maze_1[10][11] = PATH;
        maze_1[10][12] = PATH;
        maze_1[10][13] = PATH;
        maze_1[10][14] = PATH;
        maze_1[10][15] = PATH;
        maze_1[10][16] = PATH;
        maze_1[10][17] = PATH;
        maze_1[10][18] = PATH;
        maze_1[10][19] = WALL;
    
        maze_1[11][0] =  WALL;
        maze_1[11][1] =  WALL;
        maze_1[11][2] =  WALL;
        maze_1[11][3] =  WALL;
        maze_1[11][4] =  PATH;
        maze_1[11][5] =  PATH;
        maze_1[11][6] =  PATH;
        maze_1[11][7] =  PATH;
        maze_1[11][8] =  PATH;
        maze_1[11][9] =  PATH;
        maze_1[11][10] = PATH;
        maze_1[11][11] = PATH;
        maze_1[11][12] = PATH;
        maze_1[11][13] = EXIT;
        maze_1[11][14] = WALL;
        maze_1[11][15] = WALL;
        maze_1[11][16] = WALL;
        maze_1[11][17] = WALL;
        maze_1[11][18] = WALL;
        maze_1[11][19] = WALL;
    
        maze_1[12][0] = WALL;
        maze_1[12][1] = WALL;
        maze_1[12][2] = WALL;
        maze_1[12][3] = WALL;
        maze_1[12][4] = WALL;
        maze_1[12][5] = WALL;
        maze_1[12][6] = WALL;
        maze_1[12][7] = WALL;
        maze_1[12][8] = WALL;
        maze_1[12][9] = WALL;
        maze_1[12][10] = WALL;
        maze_1[12][11] = WALL;
        maze_1[12][12] = WALL;
        maze_1[12][13] = WALL;
        maze_1[12][14] = WALL;
        maze_1[12][15] = WALL;
        maze_1[12][16] = WALL;
        maze_1[12][17] = WALL;
        maze_1[12][18] = WALL;
        maze_1[12][19] = WALL;
    
        maze_1[13][0] = WALL;
        maze_1[13][1] = WALL;
        maze_1[13][2] = WALL;
        maze_1[13][3] = WALL;
        maze_1[13][4] = WALL;
        maze_1[13][5] = WALL;
        maze_1[13][6] = WALL;
        maze_1[13][7] = WALL;
        maze_1[13][8] = WALL;
        maze_1[13][9] = WALL;
        maze_1[13][10] = WALL;
        maze_1[13][11] = WALL;
        maze_1[13][12] = WALL;
        maze_1[13][13] = WALL;
        maze_1[13][14] = WALL;
        maze_1[13][15] = WALL;
        maze_1[13][16] = WALL;
        maze_1[13][17] = WALL;
        maze_1[13][18] = WALL;
        maze_1[13][19] = WALL;
    
        maze_1[14][0] = WALL;
        maze_1[14][1] = WALL;
        maze_1[14][2] = WALL;
        maze_1[14][3] = WALL;
        maze_1[14][4] = WALL;
        maze_1[14][5] = WALL;
        maze_1[14][6] = WALL;
        maze_1[14][7] = WALL;
        maze_1[14][8] = WALL;
        maze_1[14][9] = WALL;
        maze_1[14][10] = WALL;
        maze_1[14][11] = WALL;
        maze_1[14][12] = WALL;
        maze_1[14][13] = WALL;
        maze_1[14][14] = WALL;
        maze_1[14][15] = WALL;
        maze_1[14][16] = WALL;
        maze_1[14][17] = WALL;
        maze_1[14][18] = WALL;
        maze_1[14][19] = WALL;
    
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