`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 12:56:06
// Design Name: 
// Module Name: line_buffer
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

module line_buffer #(
    parameter DATA_WIDTH = 8,
    parameter IMAGE_WIDTH = 5
)(
    input clk,
    input rst_n,

    input [DATA_WIDTH-1:0] pixel_in,
    input pixel_valid,

    output reg [DATA_WIDTH-1:0] pixel_out,
    output reg pixel_out_valid
);

reg [DATA_WIDTH-1:0] buffer [0:IMAGE_WIDTH-1];
reg [$clog2(IMAGE_WIDTH)-1:0] wr_ptr;
reg row_filled;

integer i;

always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        wr_ptr <= 0;
        row_filled <= 0;
        pixel_out <= 0;
        pixel_out_valid <= 0;

        for(i=0;i<IMAGE_WIDTH;i=i+1)
            buffer[i] <= 0;
    end
    else if(pixel_valid) begin

        pixel_out <= buffer[wr_ptr];

        buffer[wr_ptr] <= pixel_in;

        pixel_out_valid <= row_filled;

        if(wr_ptr == IMAGE_WIDTH-1) begin
            wr_ptr <= 0;
            row_filled <= 1'b1;
        end
        else begin
            wr_ptr <= wr_ptr + 1'b1;
        end

    end
    else begin
        pixel_out_valid <= 1'b0;
    end
end

endmodule