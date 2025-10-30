`timescale 1ns/1ps

module dff_testbench;
  reg clk, reset, d;
  wire q, q_bar;

  // Instantiate the D flip-flop module
  d_flip_flop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );

  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // Toggle clock every 5 time units
  end

  // Test stimulus
  initial begin
    // Initialize signals
    reset = 1;
    d = 0;
    #10;
    reset = 0; // Release reset
    
    // Test various input combinations
    d = 1;
    #20;
    d = 0;
    #20;
    d = 1;
    #20;
    
    // Test with reset
    reset = 1;
    #10;
    reset = 0;
    #20;
    
    // End simulation
    $finish;
  end

  // Monitor outputs
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end
endmodule