`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 11:01:28
// Design Name: 
// Module Name: synchronous_reg_8bit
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


module synchronous_reg_8bit(
    input clk,
    input rst_n,
    input enable,
    input [7:0] data,
    output reg [7:0] q
    );
    always@(posedge clk)
        begin
            if(!rst_n) q <= 0;
            else if(enable) q <= data;
        end
endmodule
