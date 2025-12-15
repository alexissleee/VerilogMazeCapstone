`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/20/2025 04:43:38 PM
// Design Name: 
// Module Name: vga_controller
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

// done if we're lucky
module vga_controller(
    input wire clk_25MHz,         // 25 MHz pixel clock
    input wire level_select,
    output reg [9:0] x = 0,       // Pixel X coordinate (0-639)
    output reg [9:0] y = 0,       // Pixel Y coordinate (0-479)
    output reg hsync = 1,
    output reg vsync = 1,
    output wire video_on          // Active display region flag
    );
    
    // VGA 640x480 @ 60Hz Timing Parameters
    localparam H_VISIBLE   = 640;
    localparam H_FRONT     = 16;
    localparam H_PULSE     = 96;
    localparam H_BACK      = 48;
    localparam H_TOTAL     = H_VISIBLE + H_FRONT + H_PULSE + H_BACK;
    
    localparam V_VISIBLE   = 480;
    localparam V_FRONT     = 10;
    localparam V_PULSE     = 2;
    localparam V_BACK      = 33;
    localparam V_TOTAL     = V_VISIBLE + V_FRONT + V_PULSE + V_BACK;
    
    // Horizontal and vertical counters
    always @(posedge clk_25MHz) begin
        if (x == H_TOTAL - 1) begin
            x <= 0;
            if (y == V_TOTAL - 1)
                y <= 0;
            else
                y <= y + 1;
        end else begin
            x <= x + 1;
        end
    end
    
    // Generate hsync and vsync (active low)
    always @(*) begin
        hsync = ~((x >= H_VISIBLE + H_FRONT) && (x < H_VISIBLE + H_FRONT + H_PULSE));
        vsync = ~((y >= V_VISIBLE + V_FRONT) && (y < V_VISIBLE + V_FRONT + V_PULSE));
    end
    
    // Indicate active video region
    assign video_on = (x < H_VISIBLE) && (y < V_VISIBLE) && (level_select == 0);// video_on true only if level_select == 0
endmodule
