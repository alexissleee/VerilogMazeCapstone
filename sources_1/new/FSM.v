`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/20/2025 04:36:09 PM
// Design Name: 
// Module Name: FSM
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


module FSM(clk, JC, sw, vgaRed, vgaBlue, vgaGreen, Hsync, Vsync, JB, seg, an 

    );
    input wire clk;
    input wire [3:0] JC;
    input wire [1:0] sw;
    output wire [3:0] vgaRed;
    output wire [3:0] vgaBlue;
    output wire [3:0] vgaGreen;
    output wire Hsync;
    output wire Vsync;
    output wire JB;
    output wire [6:0] seg;
    output wire [3:0] an;
    
    wire clk_25MHz;
    wire second_clk;
    wire digit_mult_clk;
    
    wire [5:0] seconds;
    wire [5:0] minutes;
    
    clock_divider clocks (
        .clk(clk),
        .clk_25MHz(clk_25MHz),
        .second_clk(second_clk),
        .digit_mult_clk(digit_mult_clk)
    );
    
    wire [9:0] x, y;
    wire video_on;
    wire level_select;
    
    wire [1:0] won_screen; // initially there is no winning state
    
    wire [3:0] red, green, blue;
    wire dead;
    wire win;
    
    wire [3*15*20-1:0] maze_flat_1;
    wire [3*15*20-1:0] maze_flat_2;
    wire [3*15*20-1:0] game_over_flat;
    
    wire [3*15*20-1:0] game_won_one_star_flat;
    wire [3*15*20-1:0] game_won_two_stars_flat;
    wire [3*15*20-1:0] game_won_three_stars_flat;
    
    wire [3*15*20-1:0] maze_flat;
    
    wire [2:0] coin_count;
    
    maze_1 maze_1_sprite (
        .maze_flat(maze_flat_1)
    );
    
    maze_2 maze_2_sprite (
        .maze_flat(maze_flat_2)
    );
    
    game_won_one_star game_won_one_star_screen (
        .maze_flat(game_won_one_star_flat)
    );
    
    game_won_two_stars game_won_two_stars_screen (
        .maze_flat(game_won_two_stars_flat)
    );
        
    game_won_three_stars game_won_three_stars_screen (
        .maze_flat(game_won_three_stars_flat)
    );
    
    game_over game_over_screen(
        .maze_flat(game_over_flat)
    );
    
    

    wire btn_up; // BTN1, JC[1]
    wire btn_down; // BTN2 JC[2]
    wire btn_left; // BTN0 JC[3]
    wire btn_right; // BTN3 (orange) JC[0]
    
    parameter [1:0]
        NO_WIN = 2'b00,
        ONE_STAR = 2'b01,
        TWO_STAR = 2'b10,
        THREE_STAR = 2'b11;
    
 
//    assign sw[0] = 0;
//    assign sw[1] = 1;
    
    assign level_select = (sw[0] == 0 && sw[1] == 0); // reset state so screen is empty, and we do level select
    
    assign maze_flat = dead ? game_over_flat :
                       won_screen == ONE_STAR ? game_won_one_star_flat :
                       won_screen == TWO_STAR ? game_won_two_stars_flat :
                       won_screen == THREE_STAR ? game_won_three_stars_flat :
                       won_screen == NO_WIN && sw[0] ? maze_flat_1 :
                       won_screen == NO_WIN && sw[1] ? maze_flat_2 :
                       0;

    //assign maze_flat = game_won_one_star_flat;
                       
    vga_controller vga_control (
       .clk_25MHz(clk_25MHz),
       .level_select(level_select),
       .x(x),
       .y(y),
       .hsync(Hsync),
       .vsync(Vsync),
       .video_on(video_on)
    );
    
    debouncing debounced_btn_up (
        .button_signal_input(JC[1]),
        .clk(clk),
        .debounced_button_output(btn_up)
    );
    
    debouncing debounced_btn_down (
        .button_signal_input(JC[2]),
        .clk(clk),
        .debounced_button_output(btn_down)
    );
    
    debouncing debounced_btn_left (
        .button_signal_input(JC[0]),
        .clk(clk),
        .debounced_button_output(btn_left)
    );
    
    debouncing debounced_btn_right (
        .button_signal_input(JC[3]),
        .clk(clk),
        .debounced_button_output(btn_right)
    );
    
    counter tell_time (
        .second_clk(second_clk),
        .reset(level_select),
        .pause((win || dead || level_select)), // circular dependency idk... pause only if you won or are dead
        .seconds(seconds),
        .minutes(minutes)
    );
    
    seven_seg_display display(
        .digit_mult_clk(digit_mult_clk),
        .seconds(seconds),
        .minutes(minutes),
        .seg_display(seg),
        .digit_active(an)
    );
    
    maze_renderer actual_maze_renderer(
        .x(x),
        .y(y),
        .video_on(video_on),
        .btn_up(btn_up),
        .btn_down(btn_down),
        .btn_left(btn_left),
        .btn_right(btn_right),
        .clk(clk),
        .maze_flat(maze_flat),
        .level_select(level_select),
        .seconds(seconds),
        .red(red),
        .green(green),
        .blue(blue),
        .dead(dead),
        .win(win),
        .won_screen(won_screen),
        .coin_count(coin_count)
    );
    
    buzzer buzzer_sound (
        .clk(clk),
        .dead(dead),
        .win(win),
        .level_select(level_select),
        .buzzer(JB)
    );
    
    assign vgaRed = video_on ? red : 0;
    assign vgaGreen = video_on ? green : 0;
    assign vgaBlue = video_on ? blue : 0;
    
endmodule
