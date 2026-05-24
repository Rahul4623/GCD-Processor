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


module subtractor(
    input [3:0]x,y,input rst,
    input [1:0]cmd,
    output reg [3:0]xout,yout
    );
    always@(*)
    begin
    if(rst||cmd==2'b00)
    {xout,yout}=0;
    else if(cmd==2'b10)
    begin
    xout=x-y;
    yout=y;
    end
    else if(cmd==2'b01)
    begin
    xout=x;
    yout=y-x;
    end
    else
    begin
    xout=x;
    yout=y;
    end
    end
endmodule
