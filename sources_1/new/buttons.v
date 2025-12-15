`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/22/2025 05:19:18 PM
// Design Name: 
// Module Name: buttons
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
module buttons(clk, btn0, btn1, btn2, btn3, button_state

    );
    input wire clk;
    input wire btn0;
    input wire btn1;
    input wire btn2;
    input wire btn3;
    output reg [3:0] button_state;
    
    always @(posedge clk) begin
        button_state[0] <= btn0;
        button_state[1] <= btn1;
        button_state[2] <= btn2;
        button_state[3] <= btn3;
    end
endmodule
