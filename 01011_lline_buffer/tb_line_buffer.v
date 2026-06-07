`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 12:56:51
// Design Name: 
// Module Name: tb_line_buffer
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


module tb_line_buffer;

reg clk;
reg rst_n;

reg [7:0] pixel_in;
reg pixel_valid;

wire [7:0] pixel_out;
wire pixel_out_valid;

line_buffer #(
    .DATA_WIDTH(8),
    .IMAGE_WIDTH(5)
) dut (
    .clk(clk),
    .rst_n(rst_n),
    .pixel_in(pixel_in),
    .pixel_valid(pixel_valid),
    .pixel_out(pixel_out),
    .pixel_out_valid(pixel_out_valid)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst_n = 0;
    pixel_in = 0;
    pixel_valid = 0;

    #20;
    rst_n = 1;

    pixel_valid = 1;

    @(negedge clk) pixel_in = 8'd10;
    @(negedge clk) pixel_in = 8'd20;
    @(negedge clk) pixel_in = 8'd30;
    @(negedge clk) pixel_in = 8'd40;
    @(negedge clk) pixel_in = 8'd50;

    @(negedge clk) pixel_in = 8'd60;
    @(negedge clk) pixel_in = 8'd70;
    @(negedge clk) pixel_in = 8'd80;
    @(negedge clk) pixel_in = 8'd90;
    @(negedge clk) pixel_in = 8'd100;

    @(negedge clk);
    pixel_valid = 0;
    pixel_in = 0;

    repeat(5) @(posedge clk);

    $finish;
end

always @(posedge clk) begin
    if(pixel_out_valid)
        $display("ROW_DELAY_OUTPUT=%0d",pixel_out);
end

endmodule