`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/20/2025 04:53:28 PM
// Design Name: 
// Module Name: clock_divider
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


module clock_divider(clk, clk_25MHz, second_clk, digit_mult_clk
    );
    
    input wire clk; // assuming this is 100MHz
    output reg clk_25MHz; // downsize by 4 to get 25MHz which is what the vga runs at
    // add more clock stuff here as necessary
    output reg second_clk;
    output reg digit_mult_clk;
    
    reg [1:0] counter = 0;
    
    parameter second_clk_max = 50000000; // 1Hz used to be 100000000
    parameter digit_mult_clk_max = 200000; // start at 100Hz for now? used to be 500000
    
    reg [31:0] second_clk_counter;
    reg [31:0] digit_mult_clk_counter;
    
    initial begin
        second_clk_counter = 0;
        digit_mult_clk_counter = 0;
       
        second_clk = 0;
        digit_mult_clk = 0;
    end
    
    always @(posedge clk) begin
        counter <= counter + 1;
        clk_25MHz <= counter[1]; // divvy by 4
        
        second_clk_counter <= second_clk_counter + 1;
        digit_mult_clk_counter <= digit_mult_clk_counter + 1;
        
        if (digit_mult_clk_counter >= digit_mult_clk_max) begin
            digit_mult_clk_counter <= 0;
            digit_mult_clk <= ~digit_mult_clk;
        end 
        
        if (second_clk_counter >= second_clk_max) begin
            second_clk_counter <= 0;
            second_clk <= ~second_clk;
        end 
    end
endmodule
