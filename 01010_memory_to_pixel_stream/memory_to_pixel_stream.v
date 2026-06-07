`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 09:26:45
// Design Name: 
// Module Name: memory_to_pixel_stream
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

module memory_to_pixel_stream #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 1024,
    parameter ADDR_WIDTH = $clog2(DEPTH)
)(
    input clk,
    input rst_n,
    input start,

    output [DATA_WIDTH-1:0] pixel_out,
    output pixel_valid,
    output done
);
    
    wire [ADDR_WIDTH-1:0] mem_addr;
    wire [DATA_WIDTH-1:0] mem_data;
    
    dual_port_ram #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) u_ram (
        .clk_a(clk),
        .we_a(1'b0),
        .addr_a(mem_addr),
        .din_a({DATA_WIDTH{1'b0}}),
        .dout_a(mem_data),
    
        .clk_b(clk),
        .we_b(1'b0),
        .addr_b({ADDR_WIDTH{1'b0}}),
        .din_b({DATA_WIDTH{1'b0}}),
        .dout_b()
    );
    
    pixel_streamer #(
        .DATA_WIDTH(DATA_WIDTH),
        .DEPTH(DEPTH),
        .ADDR_WIDTH(ADDR_WIDTH)
    ) u_streamer (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
    
        .mem_addr(mem_addr),
        .mem_data(mem_data),
    
        .pixel_out(pixel_out),
        .pixel_valid(pixel_valid),
        .done(done)
    );

endmodule