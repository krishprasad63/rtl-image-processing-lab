`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 11:18:31
// Design Name: 
// Module Name: shift_reg_bidirectional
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


module shift_reg_bidirectional #(parameter N = 8)(
    input clk,
    input rst_n,
    input enable,
    input dir,
    input serial_in,
    output reg [N-1:0] q 
    );
    
    always@(posedge clk)
        begin
            if(!rst_n) q <= {N{1'b0}};
            else if(enable) begin
                if(dir) q <= {serial_in, q[N-1:1]}; //shift right
                else q <= {q[N-2:0], serial_in};//shift left
            end
        end
endmodule
