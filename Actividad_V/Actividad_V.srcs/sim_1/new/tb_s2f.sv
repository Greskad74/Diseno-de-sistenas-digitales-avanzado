`timescale 1ns / 1ps

module tb_d2f;
    // Señales del testbench
    logic clk, reset, level;
    logic more,mealy;
    
    // Instanciar el módulo bajo prueba
    d2f uut (
        .clk(clk),
        .reset(reset),
        .level(level),
        .more(more),
        .mealy(mealy)
    );
    
    
    always #5 clk = ~clk;  // Periodo de 10ns = 100MHz
    
    initial begin
        // Inicializar señales
      clk = 0;
      level = 0;
       reset = 1'bz;
       #0;
        // Esperar un ciclo completo
        @(posedge clk);
        
        level = 1;
        
        #20;
        reset = 1;
       
        #10;
        reset = 0;
        #5;
        level = 0;
        #30;
        
      
        level = 1;
        #30;
        
        level = 0;
        #20;
        
        level = 1;
        #10;
       
       level = 0 ;
       #5;
        
        
         $finish;
    end
endmodule