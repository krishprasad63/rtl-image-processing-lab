`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 13:58:25
// Design Name: 
// Module Name: serial_to_parallel_converter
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


module serial_to_parallel_converter#(parameter N = 8) (
    input clk,
    input rst_n,
    input s_in,
    output reg [N-1:0] parallel_out
    );
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) parallel_out <=  {N{1'b0}};
        else parallel_out <= {parallel_out[N-1:1], s_in};
    end
endmodule
