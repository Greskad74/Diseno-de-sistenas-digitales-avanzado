`timescale 1ns / 1ps

module tb_integracion;
    logic clk, reset, btn;
    logic [6:0] seg;
    logic [3:0] an;

    integracion uut (
        .clk(clk),
        .reset(reset),
        .btn(btn),
        .seg(seg),
        .an(an)
    );

    // Reloj 100 MHz
    always #5 clk = ~clk;

    initial begin
        // Inicializar
        clk = 0;
        reset = 1;
        btn = 0;
        
        // Reset
        #100;
        reset = 0;
        #100;
        
        
        // Pulsación 1 - Larga (debe activar AMBOS contadores)
        #1000000;  // Espera 1ms
        btn = 1;
        #40000000; // Pulso de 40ms (suficiente para debounce)
        btn = 0;
        
        // Pulsación 2  
        #30000000; // Espera 30ms
        btn = 1;
        #4000000; // Pulso de 40ms
        btn = 0;
        
        // Pulsación 3
        #30000000; // Espera 30ms
        btn = 1;
        #40000000; // Pulso de 40ms
        btn = 0;
        
        // Finalizar
        #50000000;
        $finish;
    end
endmodule