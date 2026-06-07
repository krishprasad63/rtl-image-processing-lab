`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.06.2026 09:27:59
// Design Name: 
// Module Name: tb_memory_to_pixel_stream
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

module tb_memory_to_pixel_stream;
    
    reg clk;
    reg rst_n;
    reg start;
    
    wire [7:0] pixel_out;
    wire pixel_valid;
    wire done;
    
    memory_to_pixel_stream #(
        .DATA_WIDTH(8),
        .DEPTH(16)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .start(start),
        .pixel_out(pixel_out),
        .pixel_valid(pixel_valid),
        .done(done)
    );
    
    always #5 clk = ~clk;
    
    integer i;
    
    initial begin
        clk = 0;
        rst_n = 0;
        start = 0;
    
        #20;
        rst_n = 1;
    
        dut.u_ram.mem[0] = 8'd10;
        dut.u_ram.mem[1] = 8'd20;
        dut.u_ram.mem[2] = 8'd30;
        dut.u_ram.mem[3] = 8'd40;
        dut.u_ram.mem[4] = 8'd50;
        dut.u_ram.mem[5] = 8'd60;
        dut.u_ram.mem[6] = 8'd70;
        dut.u_ram.mem[7] = 8'd80;
    
        @(posedge clk);
        start = 1'b1;
    
        @(posedge clk);
        start = 1'b0;
    
        wait(done);
    
        repeat(5) @(posedge clk);
    
        $finish;
    end
    
    always @(posedge clk) begin
        if(pixel_valid)
            $display("Time=%0t Pixel=%0d",$time,pixel_out);
    end
    
endmodule
