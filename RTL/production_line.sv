`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.11.2025 15:01:59
// Design Name: 
// Module Name: production_line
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


module production_line #(
    parameter CMAX1=10,
    parameter CMAX2=20,
    parameter CMAX3=40)(
    input logic clk,
    input logic arst_n,
    input logic en,
    input logic pos1,
    input logic pos2,
    output logic done
    );
    
    logic cnt_1;
    logic cnt_2;
    logic cnt_3;
    logic [$clog2(CMAX1):0]counter1;
    logic [$clog2(CMAX2):0]counter2;
    logic [$clog2(CMAX3):0]counter3;
    typedef enum logic [3:0]{IDLE, CUT, SET1, PASTE, CORRECT_CUT, SET2, STACK} state;
    state fsmstates;
    
    assign cnt_1 = clk;
    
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
    
    always_ff@(posedge cnt_1)begin
        if (counter1 < CMAX1) begin
            counter1 <= counter1 +1'b1;
        end else begin
            counter1 <= '0;
        end
    end

    always_ff@(posedge cnt_2)begin
        if (counter2 < CMAX2) begin
            counter2 <= counter2 +1'b1;
        end else begin
            counter2 <= '0;
        end
    end
    
    always_ff@(posedge cnt_3)begin
        if (counter3 < CMAX3) begin
            counter3 <= counter3 +1'b1;
        end else begin
            counter3 <= '0;
        end
    end

    always_ff@(posedge clk, negedge arst_n)begin
            if (arst_n == 1'b0) begin
                fsmstates <= IDLE;
                done <= 1'b0;
            end else begin
                if (fsmstates == IDLE & en) begin
                    fsmstates <= CUT;
                    done <= 1'b0;
                end else begin
                    if (fsmstates == CUT & counter1 == 10) begin
                        fsmstates <= SET1;
                    end else begin
                        if (fsmstates == SET1 & counter2 == 10) begin
                            fsmstates <= PASTE;
                        end else begin
                            if (fsmstates == SET1 & counter2 < 6 & !pos1) begin
                                fsmstates <= CORRECT_CUT;
                            end else begin
                                if (fsmstates == SET1 & counter2 < 6 & !pos1) begin
                                    fsmstates <= CORRECT_CUT;
                                end else begin
                                    if (fsmstates == CORRECT_CUT & counter2 == 10 & counter1 == 10)begin
                                        fsmstates <= CUT;
                                    end else begin
                                        if (fsmstates == PASTE & counter3 == 40) begin
                                            fsmstates <= SET2;
                                        end else begin
                                            if (fsmstates == SET2 & counter2 < 10 & !pos1 & pos2) begin
                                                fsmstates <= CORRECT_CUT;
                                            end else begin
                                                if (fsmstates == SET2 & !pos2) begin
                                                    fsmstates <= SET1;
                                                end else begin
                                                    if (fsmstates == SET2 & counter1 == 10) begin
                                                        fsmstates <= STACK;
                                                    end else begin
                                                        if (fsmstates == STACK & counter2 == 20 /*& counter2 == 10 & counter3 == 5*/) begin
                                                            fsmstates <= IDLE;
                                                            done <= 1'b1;
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end                        
                        end
                    end
                end
            end
    end
    
endmodule
