`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 11:06:00
// Design Name: 
// Module Name: n_bit_counter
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


module n_bit_counter #(parameter N=10)(
    input clk,
    input rst_n,
    input load,
    input enable,
    input [N-1:0] data,
    output reg [N-1:0] count
    );
    
    always@(posedge clk)
        begin
            if(!rst_n) count <= {N{1'b0}};
            else if (load)count <= data;
            else if (enable) count <= count + 1'b1;
        end
endmodule
