`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.11.2024 13:33:52
// Design Name: 
// Module Name: mux4x1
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


module mux2x1(
    input [3:0]a,b,input rst,
    input sel,
    output reg [3:0]out
    );
    always@(*)
    begin
    if(rst)
    out=0;
    else if(!sel)
    out=a;
    else
    out=b;
    end
endmodule
