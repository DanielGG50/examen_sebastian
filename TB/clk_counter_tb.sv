`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2025 14:37:18
// Design Name: 
// Module Name: clk_counter_tb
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


module clk_counter_tb();

bit clk;
bit arst_n;
//logic cnt_1;
logic cnt_2;
logic cnt_3;

always #10ns clk = !clk;

clk_counter clk_conter_i(
    .clk (clk),
    .arst_n (arst_n),
    .cnt_1 (cnt_2)
);

clk_counter clk_conter_i2(
    .clk (cnt_2),
    .arst_n (arst_n),
    .cnt_1 (cnt_3)
);


    initial begin
        #20ns;
        arst_n = 1'b1;
        #200ms;
        $finish;
    end
    
endmodule
