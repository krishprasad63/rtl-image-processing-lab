`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 14:06:32
// Design Name: 
// Module Name: parallel_to_serial_converter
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


module parallel_to_serial_converter #(parameter N=8)(
    input clk,
    input rst_n,
    input [N-1:0] parallel_in,
    output reg serial_out
);

    reg [$clog2(N)-1:0] count;
    
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            serial_out <= 1'b0;
            count <= 0;
        end
        else begin
            serial_out <= parallel_in[count];
    
            if(count==N-1)
                count <= 0;
            else
                count <= count+1'b1;
        end
    end
    
    endmodule
