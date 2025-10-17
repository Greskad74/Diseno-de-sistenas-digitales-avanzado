`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 16.10.2025 18:50:18
// Design Name: 
// Module Name: integracion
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


module integracion(
input logic  clk,reset,btn,
output logic [6:0] seg,
output logic [3:0] an
    );
    logic  [15:0] contenedor;   
    logic enable1, enable2;
    logic [7:0] q1,q2;
    logic level;
    
    // primer contador sin debounce
    
    edge_detect_mealy u1 (.clk(clk), .reset(reset), .level(btn), .tick(enable1)); 
    contador contador1 (.clk(clk), .reset(reset), .tick(enable1), .count_out(q1));
    // contador con debounce 
    debouncing db (.sw_inp(btn), .reset(reset), .clk(clk), .debounced_out(level));
   edge_detect_mealy u2 (.clk(clk), .reset(reset), .level(level), .tick(enable2)); 
   contador contador2 (.clk(clk), .reset(reset), .tick(enable2), .count_out(q2));
    
    assign contenedor [7:0] = q1[7:0];
    assign contenedor [15:8] = q2 [7:0];
    
        
x7segmux dis (.clk(clk), .an(an), .reset(reset), .sseg(seg),  .hex3(contenedor [15:12]), .hex2(contenedor [11:8]), .hex1(contenedor [7:4]), .hex0(contenedor[3:0]));
endmodule
