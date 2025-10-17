module contador(
    input  logic clk, tick,
    input  logic reset,
    output logic [7:0] count_out
);

    always_ff @(posedge clk or posedge reset) 
        if (reset)
            count_out <= 0;
        else if (tick)
            count_out <= count_out + 1;

endmodule