`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 09:20:43
// Design Name: 
// Module Name: pixel_streamer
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


module pixel_streamer #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 1024,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input clk,
    input rst_n,

    input start,

    output reg [ADDR_WIDTH-1:0] mem_addr,
    input [DATA_WIDTH-1:0] mem_data,

    output reg [DATA_WIDTH-1:0] pixel_out,
    output reg pixel_valid,
    output reg done
);
    
    reg streaming;
    
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n) begin
            mem_addr <= 0;
            pixel_out <= 0;
            pixel_valid <= 0;
            done <= 0;
            streaming <= 0;
        end
        else begin
    
            if(start && !streaming) begin
                streaming <= 1'b1;
                mem_addr <= 0;
                pixel_valid <= 0;
                done <= 0;
            end
            else if(streaming) begin
    
                pixel_out <= mem_data;
                pixel_valid <= 1'b1;
    
                if(mem_addr == DEPTH-1) begin
                    streaming <= 1'b0;
                    done <= 1'b1;
                end
                else begin
                    mem_addr <= mem_addr + 1'b1;
                end
    
            end
            else begin
                pixel_valid <= 1'b0;
            end
    
        end
    end
    
endmodule
