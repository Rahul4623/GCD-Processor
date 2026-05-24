`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 14.11.2024 13:58:57
// Design Name: 
// Module Name: fsm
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
module fsm(
    input rst, clk, proceed,
    input [1:0] comparision,
    output reg enable, xsel, ysel, xld, yld
);
    parameter init=3'b000, s0=3'b001, s1=3'b010, s2=3'b011,
              s3=3'b100, s4=3'b101, s5=3'b110;

    reg [2:0] state, nstate;

    always @(posedge clk) begin
        if (rst)
            state <= init;
        else
            state <= nstate;
    end

    always @(*) begin
        // defaults: no latches
        nstate = state;
        {enable, xsel, ysel, xld, yld} = 5'b0;

        case (state)
            init: begin
                if (proceed)
                    nstate = s0;
            end

            s0: begin
                nstate = s1;
            end

            s1: begin
                xld = 1'b1;
                yld = 1'b1;
                nstate = s2;
            end

            s2: begin
                case (comparision)
                    2'b10: nstate = s3;
                    2'b01: nstate = s4;
                    2'b11: nstate = s5;
                    default: nstate = s2;
                endcase
            end

            s3: begin
                xsel = 1'b1;
                xld  = 1'b1;
                nstate = s2;
            end

            s4: begin
                ysel = 1'b1;
                yld  = 1'b1;
                nstate = s2;
            end

            s5: begin
                enable = 1'b1;
                nstate = init;   // or a DONE state
            end
        endcase
    end
endmodule

/*
module fsm(
    input rst,clk,proceed,
    input [1:0]comparision,
    output reg enable,xsel,ysel,xld,yld
    );
    parameter init=3'b000,s0=3'b001,s1=3'b010,s2=3'b011,s3=3'b100,s4=3'b101,s5=3'b110;
    reg [2:0]state,nstate;
    always@(posedge clk)
    begin
    if(rst)
    begin
    {enable,xsel,ysel,xld,yld}<=0;
    state<=init;
    end
    else 
    state<=nstate;
    end
    always@(proceed,comparision,state)
    begin
    nstate=init;
    case(state)
    init : if(!proceed)
            nstate=init;
           else
            nstate=s0;
    s0 : begin
         enable=0;
         xsel=0;
         ysel=0;
         xld=0;
         yld=0;
         nstate=s1;
         end        
    s1 : begin
              enable=0;
              xsel=0;
              ysel=0;
              xld=1;
              yld=1;
              nstate=s2;
         end
    s2 : begin
              enable=0;
              if(comparision==2'b10)
              nstate=s3;
              else if(comparision==2'b01)
              nstate=s4;
              else
              begin
              nstate=s5;
              xld=0;
              yld=0;
              nstate=s5;
              end
         end     
    s3 : begin
                   enable=0;
                   xsel=1;
                   ysel=0;
                   xld=1;
                   yld=0;
                   nstate=s2;
          end
    s4 : begin
               enable=0;
               xsel=0;
               ysel=1;
               xld=0;
               yld=1;
               nstate=s2;
          end 
   s5 : begin
               enable=1;
               xsel=1;
               ysel=1;
               xld=1;
               yld=1;
               nstate=s0;
        end             
    endcase
  end             
endmodule

*/