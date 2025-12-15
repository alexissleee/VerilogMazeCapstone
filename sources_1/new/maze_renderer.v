`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 05/27/2025 05:04:45 PM
// Design Name:
// Module Name: maze_renderer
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


module maze_renderer (
    input wire [9:0] x, y,
    input wire video_on,
    input wire btn_up, btn_down, btn_left, btn_right,
    input wire clk, // Clock for registering movement
    input wire [839:0] maze_flat,
    input wire level_select,
    input wire [5:0] seconds,
    output reg [3:0] red, green, blue,
    output reg dead,
    output reg win,
    output reg [1:0] won_screen,
    output reg [2:0] coin_count

    );
   
    wire [2:0] maze [0:14][0:19];
    
    reg coin_collected [0:14][0:19];
    
    reg [8:0] init_index = 0;
    reg initialized = 0;
   
    genvar i, j;
    generate
        for (i = 0; i < 15; i = i + 1) begin : row
            for (j = 0; j < 20; j = j + 1) begin : col
                assign maze[i][j] = {
                    maze_flat[((i*20 + j)*3) + 2],
                    maze_flat[((i*20 + j)*3) + 1],
                    maze_flat[((i*20 + j)*3)]
                };
            end
        end
    endgenerate
   
    initial begin
        dead = 0;
        win = 0;
    end
   
    parameter [2:0]
        WALL = 3'b000,
        PATH = 3'b001,
        SPIKE = 3'b010,
        COIN = 3'b011,
        EXIT = 3'b100,
        EXTRA = 3'b101;
       
    parameter [11:0]
        COLOR_WALL = 12'b010100000101, // brown
        COLOR_PATH = 12'b000001111010, // cerulean
        COLOR_EXIT = 12'b000011110000, // green
        COLOR_EXTRA = 12'b000000000000, // true black
        COLOR_SPIKE = 12'b111100000000, // red
        COLOR_COIN = 12'b111111110000,
        COLOR_PLAYER = 12'b111111111111; // white
        
    parameter [1:0]
        NO_WIN = 2'b00,
        ONE_STAR = 2'b01,
        TWO_STAR = 2'b10,
        THREE_STAR = 2'b11;
        
    parameter [3:0] total_coin = 7;
       
    // Player position
    reg [4:0] player_x = 4;
    reg [3:0] player_y = 1;
   
    // Tile position (0-19 columns, 0-14 rows) this is confusing
    wire [4:0] tile_x = x / 32;
    wire [3:0] tile_y = y / 32;
   
    reg [2:0] tile;
    reg [11:0] color;
   
    // added these
    reg [1:0] dir = 2'b00;

    reg [4:0] next_x;
    reg [3:0] next_y;
    reg [2:0] maze_data; // REMOVE THIS

    reg moving = 0;
    reg [1:0] movement_stage = 0;

    initial begin
        dead = 0;
        win = 0;
        coin_count = 0;
        won_screen = NO_WIN;
    end
    
        // Direction ? next_x, next_y
    always @(*) begin
        if (level_select == 0) begin
            case (dir)
                2'b00: begin // up
                    next_x = player_x;
                    next_y = (player_y > 0) ? player_y - 1 : player_y;
                end
                2'b01: begin // down
                    next_x = player_x;
                    next_y = (player_y < 14) ? player_y + 1 : player_y;
                end
                2'b10: begin // left
                    next_x = (player_x > 0) ? player_x - 1 : player_x;
                    next_y = player_y;
                end
                2'b11: begin // right
                    next_x = (player_x < 19) ? player_x + 1 : player_x;
                    next_y = player_y;
                end
                default: begin
                    next_x = player_x;
                    next_y = player_y;
                end
            endcase
        end
    end

    // Movement logic - slide until wall or spike
    always @(posedge clk) begin

        if (level_select == 1) begin // we're in level select mode
            // Reset all state when video is off
            player_x <= 4;
            player_y <= 1;
            coin_count <= 0;
            dead <= 0;
            win <= 0;
            moving <= 0;
            dir <= 2'b00;
            init_index <= 0;
            initialized <= 0;
            won_screen <= NO_WIN;
    
//        if (level_select == 1 || win == 1 || dead == 1) begin // we're in level select mode
//            // Reset all state when video is off
//            player_x <= 4;
//            player_y <= 1;
//            coin_count <= 0;
//            dead <= 0;
//            win <= 0;
//            moving <= 0;
//            dir <= 2'b00;
//            init_index <= 0;
//            initialized <= 0;
////            next_x <= 4;
////            next_y <= 1;
        end else begin
            if (!initialized) begin
                coin_collected[init_index / 20][init_index % 20] <= 0;
                if (init_index == 299) begin
                    initialized <= 1;
                end else begin
                    init_index <= init_index + 1;
                end
            end
        
        
            if (dead == 0 && moving && win == 0) begin
                if (seconds == 0) begin // time ran out
                    dead <= 1;
                end
                
                else begin
                    case (maze[next_y][next_x])
                        PATH: begin
                            player_x <= next_x;
                            player_y <= next_y;
                        end
                        COIN: begin
                            if (coin_collected[next_y][next_x] == 0) begin
                                coin_count <= coin_count + 1;
                                coin_collected[next_y][next_x] <= 1;
                            end 
                            player_x <= next_x;
                            player_y <= next_y;
                        end
                        EXIT: begin
                            player_x <= next_x;
                            player_y <= next_y;
                            win <= 1;
                            moving <= 0;
                            if (coin_count < 4) begin
                                won_screen <= ONE_STAR;
                            end
                            else if (coin_count < total_coin) begin
                                won_screen <= TWO_STAR;
                            end
                            else begin
                                won_screen <= THREE_STAR;
                            end
                        end
                        SPIKE: begin
                            player_x <= next_x;
                            player_y <= next_y;
                            dead <= 1;
                            moving <= 0;
                        end
                        default: begin
                            moving <= 0; // hit wall or invalid
                        end
                    endcase 
                end
            end
            
            if (!moving && !dead  && !win) begin
                if (seconds == 0) begin // time ran out
                    dead <= 1;
                end
            
                else if (btn_up) begin
                    dir <= 2'b00;
                    moving <= 1;
                end else if (btn_down) begin
                    dir <= 2'b01;
                    moving <= 1;
                end else if (btn_left) begin
                    dir <= 2'b10;
                    moving <= 1;
                end else if (btn_right) begin
                    dir <= 2'b11;
                    moving <= 1;
                end
            end
        end
    end

    wire is_player = (tile_x == player_x && tile_y == player_y);

    // Color rendering
    always @(*) begin
        color = COLOR_EXTRA;

        if (x < 640 && y < 480) begin
            tile = maze[tile_y][tile_x];
            case (tile)
                WALL: color = COLOR_WALL;
                PATH: color = COLOR_PATH;
                EXIT: color = COLOR_EXIT;
                COIN: begin
                    if (coin_collected[tile_y][tile_x] == 1 && win == 0) begin // coin collected
                        color = COLOR_PATH;
                    end
                    else begin
                        color = COLOR_COIN;
                    end
                end
                SPIKE: color = COLOR_SPIKE;
                default: color = COLOR_EXTRA;
            endcase
        end

        if (is_player && win == 0 && dead == 0) begin
            color = COLOR_PLAYER;
        end

        red = color[11:8];
        green = color[7:4];
        blue = color[3:0];
    end
    
//    assign won_screen = (win == 0) ? NO_WIN :
//                        coin_count < 4 ? ONE_STAR :
//                        coin_count < total_coin ? TWO_STAR :
//                        THREE_STAR;

endmodule
