`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/29/2025 09:51:51 PM
// Design Name: 
// Module Name: seven_seg_display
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


module seven_seg_display(digit_mult_clk, seconds, minutes, seg_display, digit_active

    );

    input wire digit_mult_clk;
    input wire [5:0] seconds;
    input wire [5:0] minutes;
    output reg [6:0] seg_display;
    output reg [3:0] digit_active;
    
    reg [3:0] minutes_tens;
    reg [3:0] minutes_ones;
    reg [3:0] seconds_tens;
    reg [3:0] seconds_ones;
    
    reg [3:0] digit_to_display;
    reg [1:0] select_digit_active = 0;
    
    always @(posedge digit_mult_clk) begin
        select_digit_active <= select_digit_active + 1;
        minutes_tens <= minutes / 10;
        minutes_ones <= minutes % 10;
        seconds_tens <= seconds / 10;
        seconds_ones <= seconds % 10;
        case (select_digit_active) 
            2'b00: begin
                digit_active <= 4'b1110;
                digit_to_display <= seconds_ones;
            end
            2'b01: begin
                digit_active <= 4'b1101;
                digit_to_display <= seconds_tens;
            end
            2'b10: begin
                digit_active <= 4'b1011;
                digit_to_display <= minutes_ones;
            end
            2'b11: begin
                digit_active <= 4'b0111;
                digit_to_display <= minutes_tens;            
            end
        endcase
    end
        
    always @(*) begin
        case (digit_to_display) 
            4'd0: seg_display <= 7'b1000000;
            4'd1: seg_display <= 7'b1111001;
            4'd2: seg_display <= 7'b0100100;
            4'd3: seg_display <= 7'b0110000;
            4'd4: seg_display <= 7'b0011001;
            4'd5: seg_display <= 7'b0010010;
            4'd6: seg_display <= 7'b0000010;
            4'd7: seg_display <= 7'b1111000;
            4'd8: seg_display <= 7'b0000000;
            4'd9: seg_display <= 7'b0010000;
            default: seg_display <= 7'b1111111;
        endcase
    end

endmodule
