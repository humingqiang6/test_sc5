// Traffic Light Controller using Finite State Machine
// This module implements a traffic light controller with 4 states:
// 1. RED only (for North-South)
// 2. RED + YELLOW (for North-South, preparing to change)
// 3. GREEN only (for East-West)
// 4. GREEN + YELLOW (for East-West, preparing to change)

module traffic_light_fsm (
    input wire clk,           // System clock
    input wire reset,         // System reset
    input wire pedestrian,    // Pedestrian button input
    output reg [2:0] ns_light, // North-South light (R, Y, G)
    output reg [2:0] ew_light  // East-West light (R, Y, G)
);

    // Light control constants
    parameter RED = 3'b100;    // Red only
    parameter YELLOW = 3'b010; // Yellow only
    parameter GREEN = 3'b001;  // Green only
    parameter RED_YELLOW = 3'b110; // Red and Yellow
    parameter ALL_OFF = 3'b000; // All lights off

    // State definitions
    parameter NS_RED = 2'b00;        // North-South Red, East-West Red
    parameter NS_RED_YELLOW = 2'b01; // North-South Red-Yellow, East-West Red
    parameter EW_GREEN = 2'b10;      // North-South Red, East-West Green
    parameter EW_RED_YELLOW = 2'b11; // North-South Red, East-West Red-Yellow

    reg [1:0] current_state, next_state;
    
    // Timer counter for state duration
    reg [23:0] timer; // 24-bit counter for longer timing periods
    parameter NS_RED_TIME = 24'd5000000;    // Time for NS red light (5 seconds at 1MHz)
    parameter YELLOW_TIME = 24'd1000000;    // Time for yellow light (1 second at 1MHz)
    parameter EW_RED_TIME = 24'd5000000;    // Time for EW red light (5 seconds at 1MHz)
    parameter NS_RED_YELLOW_TIME = 24'd1000000; // Time for NS red-yellow (1 second at 1MHz)
    parameter EW_RED_YELLOW_TIME = 24'd1000000; // Time for EW red-yellow (1 second at 1MHz)

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            current_state <= NS_RED;
            timer <= 24'd0;
        end else begin
            if (current_state != next_state) begin
                current_state <= next_state;
                timer <= 24'd0; // Reset timer when changing states
            end else begin
                timer <= timer + 24'd1; // Increment timer
            end
        end
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            NS_RED: begin
                if (timer >= NS_RED_TIME || pedestrian) // If pedestrian button pressed, go to next state
                    next_state = NS_RED_YELLOW;
                else
                    next_state = NS_RED;
            end
            NS_RED_YELLOW: begin
                if (timer >= NS_RED_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_RED_YELLOW;
            end
            EW_GREEN: begin
                if (timer >= EW_RED_TIME)
                    next_state = EW_RED_YELLOW;
                else
                    next_state = EW_GREEN;
            end
            EW_RED_YELLOW: begin
                if (timer >= EW_RED_YELLOW_TIME)
                    next_state = NS_RED;
                else
                    next_state = EW_RED_YELLOW;
            end
            default: next_state = NS_RED;
        endcase
    end

    // Output logic - set the traffic lights based on current state
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            ns_light <= RED;  // North-South red
            ew_light <= RED;  // East-West red
        end else begin
            case (current_state)
                NS_RED: begin
                    ns_light <= RED;      // NS Red
                    ew_light <= RED;      // EW Red (both directions stop)
                end
                NS_RED_YELLOW: begin
                    ns_light <= RED_YELLOW; // NS Red+Yellow (prepare to change)
                    ew_light <= RED;        // EW Red
                end
                EW_GREEN: begin
                    ns_light <= RED;      // NS Red
                    ew_light <= GREEN;    // EW Green
                end
                EW_RED_YELLOW: begin
                    ns_light <= RED;        // NS Red
                    ew_light <= RED_YELLOW; // EW Red+Yellow (prepare to change)
                end
                default: begin
                    ns_light <= RED;
                    ew_light <= RED;
                end
            endcase
        end
    end

endmodule

// Testbench for traffic light controller
module traffic_light_tb;
    reg clk;
    reg reset;
    reg pedestrian;
    wire [2:0] ns_light;
    wire [2:0] ew_light;
    
    // Instantiate the traffic light controller
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .pedestrian(pedestrian),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Generate clock
    initial begin
        clk = 0;
        forever #5 clk = ~clk; // 10 time units period = 100MHz for simulation
    end
    
    // Test sequence
    initial begin
        // Initialize
        reset = 1;
        pedestrian = 0;
        #20;
        reset = 0;
        
        // Let it run through a few cycles
        #1000;
        
        // Test pedestrian button
        pedestrian = 1;
        #20;
        pedestrian = 0;
        
        // Let it run more
        #10000;
        
        $finish;
    end
    
    // Monitor outputs
    initial begin
        $monitor("Time: %0t | NS Light: %b | EW Light: %b | State: %s", 
                 $time, ns_light, ew_light, 
                 uut.current_state == uut.NS_RED ? "NS_RED" :
                 uut.current_state == uut.NS_RED_YELLOW ? "NS_RED_YELLOW" :
                 uut.current_state == uut.EW_GREEN ? "EW_GREEN" :
                 "EW_RED_YELLOW");
    end
endmodule