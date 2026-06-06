`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 13:49:24
// Design Name: 
// Module Name: handshake_interface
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


module handshake_interface(
    input clk,
    input rst_n,

    input [7:0] src_data,
    input src_valid,
    output src_ready,

    output [7:0] dst_data,
    output dst_valid,
    input dst_ready
);
    
    wire [7:0] data_a_to_b;
    wire valid_a_to_b;
    wire ready_a_to_b;
    
    image_module_a u_a(
        .clk(clk),
        .rst_n(rst_n),
    
        .in_data(src_data),
        .in_valid(src_valid),
        .in_ready(src_ready),
    
        .out_data(data_a_to_b),
        .out_valid(valid_a_to_b),
        .out_ready(ready_a_to_b)
    );
    
    image_module_b u_b(
        .clk(clk),
        .rst_n(rst_n),
    
        .in_data(data_a_to_b),
        .in_valid(valid_a_to_b),
        .in_ready(ready_a_to_b),
    
        .out_data(dst_data),
        .out_valid(dst_valid),
        .out_ready(dst_ready)
    );

endmodule
