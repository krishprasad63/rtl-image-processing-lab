`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06.06.2026 14:37:13
// Design Name: 
// Module Name: tb_handshake_interface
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


module tb_handshake_interface;

    reg clk;
    reg rst_n;
    
    reg [7:0] src_data;
    reg src_valid;
    wire src_ready;
    
    wire [7:0] dst_data;
    wire dst_valid;
    reg dst_ready;
    
    handshake_interface dut(
        .clk(clk),
        .rst_n(rst_n),
    
        .src_data(src_data),
        .src_valid(src_valid),
        .src_ready(src_ready),
    
        .dst_data(dst_data),
        .dst_valid(dst_valid),
        .dst_ready(dst_ready)
    );
    
    always #5 clk=~clk;
    
    initial begin
        clk=0;
        rst_n=0;
        src_data=0;
        src_valid=0;
        dst_ready=0;
    
        #20;
        rst_n=1;
    
        // Normal transfers
        @(posedge clk);
        src_valid=1;
        dst_ready=1;
        src_data=8'd10;
    
        wait(src_ready);
        @(posedge clk);
        src_data=8'd20;
    
        wait(src_ready);
        @(posedge clk);
        src_data=8'd30;
    
        // Stall downstream
        @(posedge clk);
        dst_ready=0;
        src_data=8'd40;
    
        repeat(4) @(posedge clk);
    
        // Resume
        dst_ready=1;
    
        wait(src_ready);
        @(posedge clk);
        src_data=8'd50;
    
        wait(src_ready);
        @(posedge clk);
        src_valid=0;
    
        repeat(10) @(posedge clk);
    
        $finish;
    end
    
    always@(posedge clk) begin
        if(dst_valid&&dst_ready) begin
            $display("Time=%0t Output=%0d",$time,dst_data);
        end
    end
    
endmodule

