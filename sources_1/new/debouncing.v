`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/27/2025 04:50:14 PM
// Design Name: 
// Module Name: debouncing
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

// done cuz we're lucky
module debouncing(button_signal_input, clk, debounced_button_output
    );
    
    input wire button_signal_input;
    input wire clk;
    output reg debounced_button_output;
    
    parameter max_counter = 5; // change later if needed
    reg [4:0] counter = 0; // for now
    reg last_stable_button_state = 0;
    
    always @(posedge clk) begin
        if (button_signal_input == last_stable_button_state) begin
            if (counter < max_counter) begin
                counter <= counter + 1;
            end
            else begin
                debounced_button_output <= last_stable_button_state;
            end
        end
        else begin
            counter <= 0;
        end
        
        if (counter == max_counter) begin
            last_stable_button_state <= button_signal_input;
        end
    end
    
endmodule
