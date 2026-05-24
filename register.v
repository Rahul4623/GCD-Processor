`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.11.2024 13:54:12
// Design Name: 
// Module Name: register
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


module register(
    input rst,clk,load,
    input [3:0]in,
    output reg [3:0]out
    );
    always@(posedge clk)
    begin
    if(rst)
    out<=0;
    else if(load)
    out<=in;
    end
endmodule
