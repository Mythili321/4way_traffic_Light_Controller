`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/05/2025 11:46:55 AM
// Design Name: 
// Module Name: traffictb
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

module traffictb;
  reg clk,reset;
  wire a_g,a_r,a_y,b_g,b_r,b_y,c_r,c_y,c_g,d_r,d_y,d_g;
  trafficlight dut (.clk(clk), .reset(reset), .a_r(a_r), .a_y(a_y), .a_g(a_g), .b_r(b_r), .b_y(b_y), .b_g(b_g), .c_r(c_r), .c_y(c_y), .c_g(c_g), .d_r(d_r), .d_y(d_y), .d_g(d_g));
  
  initial begin
    clk=0;
    forever #5 clk=~clk;
  end
  initial begin
    $dumpfile("file.vcd");
    $dumpvars(0,traffictb);
    reset=0;
   #10 reset=1;
    #15 reset=0;
    #1000;
    $finish;
  end
endmodule

