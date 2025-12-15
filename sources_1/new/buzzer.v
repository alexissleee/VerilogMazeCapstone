`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2025 04:49:16 PM
// Design Name: 
// Module Name: buzzer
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


module buzzer(clk, dead, win, level_select, buzzer
    );
    
    input wire clk;
    input wire dead;
    input wire win;
    input wire level_select;
    output reg buzzer;
    
    reg [26:0] timer = 0;  // Enough bits for 100M cycles (1 second @ 100MHz)
    reg [19:0] counter = 0;
    reg [19:0] half_period = 0;
    reg active = 0;
    reg already_ran = 0;

    parameter A2_HALF_PERIOD = 454545; // ~110 Hz (dead)
    parameter C5_HALF_PERIOD = 95534;  // ~523 Hz (win)

    parameter TIMER_LIMIT = 100_000_000; // 1 second @ 100 MHz

    always @(posedge clk) begin
        // Start buzzer on rising edge of dead or win if not already active
        if (level_select == 1) begin
            already_ran <= 0;
        end
        else begin
            if ((dead || win) && !active && already_ran == 0) begin
                active <= 1;
                timer <= 0;
                half_period <= dead ? A2_HALF_PERIOD : C5_HALF_PERIOD;
                buzzer <= 0;
                counter <= 0;
            end else if (active && already_ran == 0) begin
                if (timer < TIMER_LIMIT - 1) begin
                    timer <= timer + 1;
    
                    if (counter >= half_period - 1) begin
                        counter <= 0;
                        buzzer <= ~buzzer;
                    end else begin
                        counter <= counter + 1;
                    end
                end else begin
                    // 1 second elapsed: stop buzzer
                    active <= 0;
                    buzzer <= 0;
                    counter <= 0;
                    half_period <= 0;
                    timer <= 0;
                    already_ran <= 1;
                end
            end else begin
                // Not active, silence buzzer
                buzzer <= 0;
                timer <= 0;
                counter <= 0;
                half_period <= 0;
            end
        end
    end

endmodule
