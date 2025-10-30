// Testbench for D Flip-Flop
module d_flipflop_tb;
  
  // Inputs
  reg clk;
  reg reset;
  reg d;
  
  // Outputs
  wire q;
  wire q_bar;
  
  // Instantiate the D Flip-Flop module
  // Note: Assuming the D flip-flop module is named 'd_flipflop'
  // with inputs clk, reset, d and outputs q, q_bar
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Clock generation
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Toggle clock every 5 time units
  end
  
  // Test stimulus
  initial begin
    // Initialize inputs
    reset = 1;
    d = 0;
    
    // Wait for a few clock cycles with reset active
    #10;
    
    // Deassert reset
    reset = 0;
    
    // Apply test vectors
    #10 d = 1;      // Set D to 1
    #20 d = 0;      // Set D to 0
    #20 d = 1;      // Set D to 1
    #20 d = 0;      // Set D to 0
    
    // Test with reset
    #10 reset = 1;  // Assert reset
    #10 reset = 0;  // Deassert reset
    #10 d = 1;      // Set D to 1 after reset
    
    // End simulation
    #20 $finish;
  end
  
  // Monitor outputs
  initial begin
    $monitor("Time: %0t | Reset: %b | D: %b | Q: %b | Q_bar: %b", 
             $time, reset, d, q, q_bar);
  end
  
endmodule