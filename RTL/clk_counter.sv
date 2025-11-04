`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2025 14:17:24
// Design Name: 
// Module Name: clk_counter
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


module clk_counter(
    input logic clk,
    input logic arst_n,
    output logic cnt_1
    );
    
    logic [2:0] counter;
    
    always_ff@(posedge clk, negedge arst_n)begin
        if (arst_n == 1'b0)begin
            counter <= '0;
            cnt_1 <= 1'b0;
        end else begin
            if (counter < 1) begin
                cnt_1 <= 1'b0;
                counter <= counter + 1'b1;
            end else begin
                cnt_1 <= 1'b1;
                counter <= '0;
            end
        end
    end
    
endmodule

    /*
    always_ff@(posedge clk, negedge arst_n)begin
        if (arst_n == 1'b0) begin
            cnt_1 <= 1'b0;
            cnt_2 <= 1'b0;
            cnt_3 <= 1'b0;
            logic_count <= '0;
        end else begin
            if (logic_count < 3'b010) begin
                cnt_2 <= 1'b0;
                cnt_3 <= 1'b0; 
                logic_count <= logic_count + 1'b1;
            end else begin
                if (logic_count == 3'b010) begin
                    cnt_2 <= 1'b1;
                    cnt_2 <= 1'b0;
                    logic_count <= logic_count + 1'b1;
                end else begin
                    if (logic_count < 3'b100)begin
                        cnt_2 <= 1'b0;
                        cnt_3 <= 1'b0;
                        logic_count <= logic_count + 1'b1;
                    end else begin
                        cnt_2 <= 1'b1;
                        cnt_3 <= 1'b1;
                        logic_count <= 1'b0;
                    end
                end
            end
        end
    end
    
    assign cnt_1 = clk;
    
endmodule
*/
