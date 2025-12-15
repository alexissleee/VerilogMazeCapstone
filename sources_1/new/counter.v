`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/29/2025 09:50:52 PM
// Design Name: 
// Module Name: counter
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


module counter(second_clk, reset, pause, seconds, minutes

    );
   
    input wire second_clk;
    input wire reset;
    input wire pause;
    output reg [5:0] seconds; // up to 59
    output reg [5:0] minutes; // up to 59
   
    parameter limit = 0;
    
    initial begin
        seconds = 59;
        minutes = 0;
        
    end
    
    always @(posedge second_clk) begin
        if (reset || pause) begin
            seconds <= 59;
            minutes <= 0;
        end
        if (!pause) begin // only increment if not on pauseunpaused
            if (seconds == limit) begin
                seconds <= 0;
            end
            else begin
                seconds <= seconds - 1;
            end 
        end
    end
endmodule
