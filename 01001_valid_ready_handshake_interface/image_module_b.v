`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 13:47:57
// Design Name: 
// Module Name: image_module_b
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


module image_module_b(
    input clk,
    input rst_n,

    input [7:0] in_data,
    input in_valid,
    output in_ready,

    output reg [7:0] out_data,
    output reg out_valid,
    input out_ready
);

    assign in_ready=!out_valid||out_ready;
    
    always@(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            out_data<=8'd0;
            out_valid<=1'b0;
        end
        else if(in_ready) begin
            out_valid<=in_valid;
    
            if(in_valid)
                out_data<=in_data>>1;
        end
    end
    
endmodule
