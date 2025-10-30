// Traffic Light Controller using Finite State Machine
// This module controls a traffic light system with 4 states:
// 1. Green for main road (30 seconds)
// 2. Yellow for main road (5 seconds) 
// 3. Red for main road, Green for side road (25 seconds)
// 4. Red for main road, Yellow for side road (5 seconds)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // Reset signal
    output reg [2:0] main_light,  // Main road: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
    output reg [2:0] side_light   // Side road: 3'b001=Green, 3'b010=Yellow, 3'b100=Red
);

    // Define states
    parameter IDLE = 3'b000,
              MAIN_GREEN = 3'b001,
              MAIN_YELLOW = 3'b010,
              SIDE_GREEN = 3'b011,
              SIDE_YELLOW = 3'b100;

    // State register
    reg [2:0] current_state, next_state;

    // Counter for timing (assuming 1Hz clock for simplicity)
    reg [5:0] counter;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= IDLE;
            counter <= 6'd0;
        end
        else begin
            if (counter == 0) begin
                current_state <= next_state;
                // Set counter based on next state
                case (next_state)
                    MAIN_GREEN:  counter <= 6'd30;  // 30 seconds for main green
                    MAIN_YELLOW: counter <= 6'd5;   // 5 seconds for main yellow
                    SIDE_GREEN:  counter <= 6'd25;  // 25 seconds for side green
                    SIDE_YELLOW: counter <= 6'd5;   // 5 seconds for side yellow
                    default:     counter <= 6'd0;
                end
            end
            else begin
                counter <= counter - 1;
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = MAIN_GREEN;
            MAIN_GREEN: 
                if (counter == 0) next_state = MAIN_YELLOW;
                else next_state = MAIN_GREEN;
            MAIN_YELLOW:
                if (counter == 0) next_state = SIDE_GREEN;
                else next_state = MAIN_YELLOW;
            SIDE_GREEN:
                if (counter == 0) next_state = SIDE_YELLOW;
                else next_state = SIDE_GREEN;
            SIDE_YELLOW:
                if (counter == 0) next_state = MAIN_GREEN;
                else next_state = SIDE_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic - set light values based on current state
    always @(*) begin
        case (current_state)
            IDLE: begin
                main_light = 3'b100;  // Red
                side_light = 3'b100;  // Red
            end
            MAIN_GREEN: begin
                main_light = 3'b001;  // Green
                side_light = 3'b100;  // Red
            end
            MAIN_YELLOW: begin
                main_light = 3'b010;  // Yellow
                side_light = 3'b100;  // Red
            end
            SIDE_GREEN: begin
                main_light = 3'b100;  // Red
                side_light = 3'b001;  // Green
            end
            SIDE_YELLOW: begin
                main_light = 3'b100;  // Red
                side_light = 3'b010;  // Yellow
            end
            default: begin
                main_light = 3'b100;  // Red
                side_light = 3'b100;  // Red
            end
        endcase
    end

endmodule

// Testbench for traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] main_light, side_light;

    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .main_light(main_light),
        .side_light(side_light)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #500 clk = ~clk;  // 1KHz clock (for simulation, adjust as needed)
    end

    // Test sequence
    initial begin
        $display("Time, Main Light, Side Light");
        $monitor("%0t, %0b, %0b", $time, main_light, side_light);
        
        reset = 1;
        #1000;
        reset = 0;
        
        #200000;  // Run simulation for 200 seconds (with 1KHz clock)
        
        $finish;
    end

endmodule