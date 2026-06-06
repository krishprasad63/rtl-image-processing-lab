`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 13:56:29
// Design Name: 
// Module Name: fsm_FF_detector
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


module fsm_ff_detector(
    input clk,
    input rst_n,
    input din,
    output reg detected
);
    
    localparam S0=4'd0,
               S1=4'd1,
               S2=4'd2,
               S3=4'd3,
               S4=4'd4,
               S5=4'd5,
               S6=4'd6,
               S7=4'd7,
               S8=4'd8;
    
    reg [3:0] state,next_state;
    
    always @(posedge clk or negedge rst_n) begin
        if(!rst_n)
            state<=S0;
        else
            state<=next_state;
    end
    
    always @(*) begin
        case(state)
            S0:next_state=din?S1:S0;
            S1:next_state=din?S2:S0;
            S2:next_state=din?S3:S0;
            S3:next_state=din?S4:S0;
            S4:next_state=din?S5:S0;
            S5:next_state=din?S6:S0;
            S6:next_state=din?S7:S0;
            S7:next_state=din?S8:S0;
            S8:next_state=din?S8:S0;
            default:next_state=S0;
        endcase
    end
    
    always @(*) begin
        detected=(state==S8);
    end

endmodule
