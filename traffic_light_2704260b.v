// Traffic Light Controller using Finite State Machine
// Designed for a simple traffic light system with pedestrian crossing

module traffic_light_fsm (
    input wire clk,          // System clock
    input wire reset,        // Reset signal (active high)
    input wire pedestrian,   // Pedestrian button (active high)
    output reg [2:0] ns_light, // North-South traffic light (000=off, 001=red, 010=yellow, 100=green)
    output reg [2:0] ew_light  // East-West traffic light (000=off, 001=red, 010=yellow, 100=green)
);

// Define states for the traffic light FSM
parameter IDLE = 3'b000;
parameter NS_GREEN = 3'b001;     // North-South green, East-West red
parameter NS_YELLOW = 3'b010;    // North-South yellow, East-West red
parameter EW_GREEN = 3'b011;     // North-South red, East-West green
parameter EW_YELLOW = 3'b100;    // North-South red, East-West yellow
parameter PED_WAIT = 3'b101;     // Both red, waiting for pedestrian to cross

// Internal signals
reg [2:0] current_state, next_state;
reg [23:0] counter;              // 24-bit counter for timing
reg [23:0] counter_max;          // Maximum count value for timing
reg pedestrian_pressed;          // Detect rising edge of pedestrian button
reg prev_pedestrian;

// Timing parameters (in clock cycles at 50MHz, assuming 1s = 50,000,000 cycles)
parameter T_NS_GREEN = 25000000;  // 0.5 seconds * 50MHz = 25M cycles (reduced for simulation)
parameter T_NS_YELLOW = 5000000;  // 0.1 seconds * 50MHz = 5M cycles (reduced for simulation)
parameter T_EW_GREEN = 25000000;  // 0.5 seconds * 50MHz = 25M cycles (reduced for simulation)
parameter T_EW_YELLOW = 5000000;  // 0.1 seconds * 50MHz = 5M cycles (reduced for simulation)
parameter T_PED_WAIT = 10000000;  // 0.2 seconds * 50MHz = 10M cycles (reduced for simulation)

// Register to detect rising edge of pedestrian button
always @(posedge clk or posedge reset) begin
    if (reset) begin
        prev_pedestrian <= 1'b0;
        pedestrian_pressed <= 1'b0;
    end else begin
        prev_pedestrian <= pedestrian;
        pedestrian_pressed <= pedestrian & ~prev_pedestrian; // Rising edge detection
    end
end

// State register
always @(posedge clk or posedge reset) begin
    if (reset) begin
        current_state <= IDLE;
        counter <= 24'd0;
    end else begin
        current_state <= next_state;
        if (current_state != next_state) begin
            counter <= 24'd0;  // Reset counter when changing state
        end else begin
            counter <= counter + 1;  // Increment counter
        end
    end
end

// Next state logic
always @(*) begin
    case (current_state)
        IDLE: begin
            if (!reset) 
                next_state = NS_GREEN;
            else
                next_state = IDLE;
        end
        
        NS_GREEN: begin
            if (pedestrian_pressed || counter >= T_NS_GREEN)
                next_state = NS_YELLOW;
            else
                next_state = NS_GREEN;
        end
        
        NS_YELLOW: begin
            if (counter >= T_NS_YELLOW)
                next_state = EW_GREEN;
            else
                next_state = NS_YELLOW;
        end
        
        EW_GREEN: begin
            if (pedestrian_pressed || counter >= T_EW_GREEN)
                next_state = EW_YELLOW;
            else
                next_state = EW_GREEN;
        end
        
        EW_YELLOW: begin
            if (counter >= T_EW_YELLOW)
                next_state = NS_GREEN;  // Cycle back to NS_GREEN
            else
                next_state = EW_YELLOW;
        end
        
        default: next_state = IDLE;
    endcase
end

// Output logic - set traffic light states based on current state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        ns_light <= 3'b001;  // Red
        ew_light <= 3'b001;  // Red
    end else begin
        case (current_state)
            NS_GREEN: begin
                ns_light <= 3'b100;  // Green
                ew_light <= 3'b001;  // Red
            end
            NS_YELLOW: begin
                ns_light <= 3'b010;  // Yellow
                ew_light <= 3'b001;  // Red
            end
            EW_GREEN: begin
                ns_light <= 3'b001;  // Red
                ew_light <= 3'b100;  // Green
            end
            EW_YELLOW: begin
                ns_light <= 3'b001;  // Red
                ew_light <= 3'b010;  // Yellow
            end
            default: begin
                ns_light <= 3'b001;  // Red
                ew_light <= 3'b001;  // Red
            end
        endcase
    end
end

endmodule