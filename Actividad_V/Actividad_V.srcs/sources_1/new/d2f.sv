 `timescale 1ns / 1ps
module d2f(
    input  logic clk, reset,
    input  logic level,
    output logic more,mealy
);
    
    edge_detect_mealy d1 (   .clk(clk), .level(level), .reset(reset), .tick(mealy)   );

   edge_detect_moore d2 ( .clk(clk),.level(level), .reset(reset), .tick(more)  );

endmodule
