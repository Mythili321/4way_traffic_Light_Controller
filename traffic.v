`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/05/2025 11:40:12 AM
// Design Name: 
// Module Name: traffic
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
module trafficlight(input clk,reset,output reg a_y,a_g,a_r,b_r,b_y,b_g,c_r,c_y,c_g,d_r,d_y,d_g);
  reg [3:0] state;
  reg [3:0] count;
  
  localparam a_green=3'd0;
  localparam a_yellow=3'd1;
  localparam b_green=3'd2;
  localparam b_yellow=3'd3;
  localparam c_green=3'd4;
  localparam c_yellow=3'd5;
  localparam d_green=3'd6;
  localparam d_yellow=3'd7;
  localparam green_time=10;
  localparam yellow_time=4;
  
  always @ (posedge clk or posedge reset)
    begin
      if (reset) begin
        state<=a_green;
        count<=0;
      end
      else begin
        if(state==a_green) begin 
          count<=count+1;
          if (count==green_time) begin
            state<=a_yellow;
            count<=0;
          end
        end
          
        else if (state==a_yellow) begin
          count<=count+1;
          if(count==yellow_time) begin
            state<=b_green;
            count<=0;
          end
        end
        else if (state==b_green) begin
          count<=count+1;
          if (count==green_time) begin
            state<=b_yellow;
            count<=0;
          end
        end
        else if(state==b_yellow) begin
          count<=count+1;
          if (count==yellow_time) begin
            state<=c_green;
            count<=0;
          end
        end
        else if (state==c_green) begin
          count<=count+1;
          if (count==green_time) begin
            state<=c_yellow;
            count<=0;
          end
        end
        else if (state==c_yellow) begin
          count<=count+1;
          if (count==yellow_time) begin
            state<=d_green;
            count<=0;
          end
        end
        else if (state==d_green) begin
          count<=count+1;
          if(count==green_time) begin
            state<=d_yellow;
            count<=0;
          end
        end
        else if (state==d_yellow) begin
          count<=count+1;
          if (count==yellow_time)
            begin
              state<=a_green;
              count<=0;
            end
        end
      end
    end
      always @(*)
        begin
          a_r=1; a_y=0; a_g=0;
          b_r=1; b_y=0; b_g=0;
          c_r=1; c_y=0; c_g=0;
          d_r=1; d_y=0; d_g=0;
          
          if (state==a_green) begin
            a_r=0; a_y=0; a_g=1;
          end
          else if (state==a_yellow) begin
            a_r=0; a_y=1; a_g=0;
          end
          else if (state==b_green) begin
            b_r=0; b_y=0; b_g=1;
          end
          else if (state==b_yellow) begin
            b_r=0; b_y=1; b_g=0;
          end
          else if (state==c_green) begin
            c_g=1; c_y=0; c_r=0;
          end
          else if (state==c_yellow) begin
            c_y=1; c_r=0; c_g=0;
          end
          else if (state==d_green) begin
            d_g=1; d_y=0; d_r=0;
          end
          else if (state==d_yellow) begin
            d_y=1; d_g=0; d_r=0;
          end
        end
endmodule
      
          

