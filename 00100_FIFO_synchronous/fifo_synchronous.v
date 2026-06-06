`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.06.2026 11:48:39
// Design Name: 
// Module Name: fifo_synchronous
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

module fifo_synchronous #(
    parameter DATA_WIDTH = 8,
    parameter DEPTH = 16
)(
    input clk,
    input rst_n,
    input write_en,
    input read_en,
    input [DATA_WIDTH-1:0] write_data,
    output reg  [DATA_WIDTH-1:0] read_data,
    output full,
    output empty
);

localparam ADDR_WIDTH = $clog2(DEPTH);

reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

reg [ADDR_WIDTH-1:0] wr_ptr;
reg [ADDR_WIDTH-1:0] rd_ptr;

/*
count stores occupancy.
Must count from 0 to DEPTH.
*/
reg [ADDR_WIDTH:0] count;

assign empty = (count == 0);
assign full  = (count == DEPTH);

always @(posedge clk) begin
    if (!rst_n) begin
        wr_ptr    <= 0;
        rd_ptr    <= 0;
        count     <= 0;
        read_data <= {DATA_WIDTH{1'b0}};
    end
    else begin

        case ({write_en, read_en})

        //--------------------------------------------------
        // WRITE ONLY
        //--------------------------------------------------
        2'b10: begin
            if (!full) begin

                mem[wr_ptr] <= write_data;

                if (wr_ptr == DEPTH-1)
                    wr_ptr <= 0;
                else
                    wr_ptr <= wr_ptr + 1'b1;

                count <= count + 1'b1;
            end
        end

        //--------------------------------------------------
        // READ ONLY
        //--------------------------------------------------
        2'b01: begin
            if (!empty) begin

                read_data <= mem[rd_ptr];

                if (rd_ptr == DEPTH-1)
                    rd_ptr <= 0;
                else
                    rd_ptr <= rd_ptr + 1'b1;

                count <= count - 1'b1;
            end
        end

        //--------------------------------------------------
        // SIMULTANEOUS READ + WRITE
        //--------------------------------------------------
        2'b11: begin

            // FIFO EMPTY
            if (empty) begin

                mem[wr_ptr] <= write_data;

                if (wr_ptr == DEPTH-1)
                    wr_ptr <= 0;
                else
                    wr_ptr <= wr_ptr + 1'b1;

                count <= count + 1'b1;
            end

            // FIFO FULL
            else if (full) begin

                read_data <= mem[rd_ptr];

                if (rd_ptr == DEPTH-1)
                    rd_ptr <= 0;
                else
                    rd_ptr <= rd_ptr + 1'b1;

                count <= count - 1'b1;
            end

            // NORMAL CASE
            else begin

                mem[wr_ptr] <= write_data;
                read_data   <= mem[rd_ptr];

                if (wr_ptr == DEPTH-1)
                    wr_ptr <= 0;
                else
                    wr_ptr <= wr_ptr + 1'b1;

                if (rd_ptr == DEPTH-1)
                    rd_ptr <= 0;
                else
                    rd_ptr <= rd_ptr + 1'b1;

                // occupancy unchanged
                count <= count;
            end
        end

        default: begin
            count <= count;
        end

        endcase

    end
end

endmodule
