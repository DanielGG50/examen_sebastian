`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2025 16:01:08
// Design Name: 
// Module Name: production_line_tb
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


module production_line_tb();

bit clk;
bit arst_n;
logic en;
bit pos1;
bit pos2;
logic done;

always #5ns clk = !clk;
//always #7ns pos1 = !pos1;
//always #13ns pos2 = !pos2;

production_line #(
    .CMAX1 (10),
    .CMAX2 (20),
    .CMAX3 (40)
)production_line_i(
    .clk (clk),
    .arst_n (arst_n),
    .en (en),
    .pos1 (pos1),
    .pos2 (pos2),
    .done (done)
);

    initial begin
        #20ns;
        arst_n = 1'b1;
        pos1 = 1'b1;
        pos2 = 1'b1;
        en = 1'b1;
        //std::randomize(pos1);
        //std::randomize(pos1);
        #1ms;
        $finish;
    end

endmodule
