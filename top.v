`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.11.2024 14:26:05
// Design Name: 
// Module Name: top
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


`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Cleaned top module for FPGA implementation
//////////////////////////////////////////////////////////////////////////////////

module top(
    input  [3:0] x_i,
    input  [3:0] y_i,
    input        go_i,
    input        clk,
    input        rst,
    output [3:0] out
    );

    wire [3:0] xout;
    wire [3:0] yout;
    wire [3:0] inx;
    wire [3:0] iny;
    wire [3:0] outx;
    wire [3:0] outy;
    wire       xsel;
    wire       ysel;
    wire       xld;
    wire       yld;
    wire       enable;
    wire [1:0] comparision;

    mux2x1 mx (
        .a   (x_i),
        .b   (xout),
        .rst (rst),
        .sel (xsel),
        .out (inx)
    );

    mux2x1 my (
        .a   (y_i),
        .b   (yout),
        .rst (rst),
        .sel (ysel),
        .out (iny)
    );

    fsm f1 (
        .rst        (rst),
        .clk        (clk),
        .proceed    (go_i),
        .comparision(comparision),
        .enable     (enable),
        .xsel       (xsel),
        .ysel       (ysel),
        .xld        (xld),
        .yld        (yld)
    );

    register rx (
        .rst  (rst),
        .clk  (clk),
        .load (xld),
        .in   (inx),
        .out  (outx)
    );

    register ry (
        .rst  (rst),
        .clk  (clk),
        .load (yld),
        .in   (iny),
        .out  (outy)
    );

    // Store the final GCD result directly from X register path
    register rout (
        .rst  (rst),
        .clk  (clk),
        .load (enable),
        .in   (outx),
        .out  (out)
    );

    comparator c1 (
        .x   (outx),
        .y   (outy),
        .rst (rst),
        .out (comparision)
    );

    subtractor s1 (
        .x    (outx),
        .y    (outy),
        .rst  (rst),
        .cmd  (comparision),
        .xout (xout),
        .yout (yout)
    );

endmodule


/*
module top(
    input [3:0]x_i,y_i,
    input go_i,clk,rst,
    output[3:0]out
    );
   wire [3:0]xout,yout,inx,iny,outx,outy;
   wire xsel,ysel,xld,yld,enable;
   wire [1:0]comparision;
   
    mux2x1 mx(x_i,xout,rst,xsel,inx);
    mux2x1 my(y_i,yout,rst,ysel,iny);
    fsm f1(rst,clk,go_i,comparision,enable,xsel,ysel,xld,yld);
    register rx(rst,clk,xld,inx,outx);
    register ry(rst,clk,yld,iny,outy);
    register rout(rst,clk,enable,inx,out);
    comparator c1(outx,outy,rst,comparision);     
    subtractor s1(outx,outy,rst,comparision,xout,yout); 
endmodule
*/