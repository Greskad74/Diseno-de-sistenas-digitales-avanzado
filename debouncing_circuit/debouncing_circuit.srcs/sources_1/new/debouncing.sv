`timescale 1ns / 1ps

module debouncing(
    input logic clk, reset,
    input logic sw_inp,
    output logic debounced_out
);
    // counter bits for 10ms tick (2^N * 10ns)
    localparam N = 20;
    typedef enum {zero, wait1_1, wait1_2, wait1_3,
                 one, wait0_1, wait0_2, wait0_3} state_type;
    
    // signal declaration
    state_type state_reg, state_next;
    logic [N-1:0] q_reg, q_next;
    logic m_tick;
    
    // counter to generate 10ms tick
    always_ff @(posedge clk or posedge reset)
        if (reset)
            q_reg <= 0;
        else
            q_reg <= q_next;
    
    // next-state logic for counter
    assign q_next = q_reg + 1;
    
    // output tick every 2^N cycles (~10ms at 100MHz)
    assign m_tick = (q_reg == 0) ? 1'b1 : 1'b0;
    
    // debouncing FSM
    // state register
    always_ff @(posedge clk or posedge reset)
        if (reset)
            state_reg <= zero;
        else
            state_reg <= state_next;
    
    // next-state logic and output logic
    always_comb
    begin
        state_next = state_reg; // default state
        debounced_out = 1'b0;   // default output
        
        case (state_reg)
            zero:
                begin
                    debounced_out = 1'b0;
                    if (sw_inp)
                        state_next = wait1_1;
                end
            
            wait1_1:
                begin
                    debounced_out = 1'b0;
                    if (~sw_inp)
                        state_next = zero;
                    else if (m_tick)
                        state_next = wait1_2;
                end
            
            wait1_2:
                begin
                    debounced_out = 1'b0;
                    if (~sw_inp)
                        state_next = zero;
                    else if (m_tick)
                        state_next = wait1_3;
                end
            
            wait1_3:
                begin
                    debounced_out = 1'b0;
                    if (~sw_inp)
                        state_next = zero;
                    else if (m_tick)
                        state_next = one;
                end
            
            one:
                begin
                    debounced_out = 1'b1;
                    if (~sw_inp)
                        state_next = wait0_1;
                end
            
            wait0_1:
                begin
                    debounced_out = 1'b1;
                    if (sw_inp)
                        state_next = one;
                    else if (m_tick)
                        state_next = wait0_2;
                end
            
            wait0_2:
                begin
                    debounced_out = 1'b1;
                    if (sw_inp)
                        state_next = one;
                    else if (m_tick)
                        state_next = wait0_3;
                end
            
            wait0_3:
                begin
                    debounced_out = 1'b1;
                    if (sw_inp)
                        state_next = one;
                    else if (m_tick)
                        state_next = zero;
                end
            
            default: 
                begin
                    state_next = zero;
                    debounced_out = 1'b0;
                end
        endcase
    end
endmodule