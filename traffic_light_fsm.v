// Traffic Light Controller using Finite State Machine
module traffic_light_fsm (
    input wire clk,
    input wire reset,
    output reg [2:0] ns_light,  // North-South light: [2]Red, [1]Yellow, [0]Green
    output reg [2:0] ew_light   // East-West light: [2]Red, [1]Yellow, [0]Green
);

    // Define states
    parameter IDLE = 3'b000,
              NS_GREEN = 3'b001,    // North-South Green, East-West Red
              NS_YELLOW = 3'b010,   // North-South Yellow, East-West Red
              EW_GREEN = 3'b011,    // North-South Red, East-West Green
              EW_YELLOW = 3'b100;   // North-South Red, East-West Yellow

    reg [2:0] current_state, next_state;
    
    // Timer for controlling light durations
    reg [21:0] timer;  // 22-bit timer for longer delays
    parameter NS_GREEN_TIME = 22'd30000000,  // 30 seconds at 1Hz (for simulation, would be shorter in real design)
              NS_YELLOW_TIME = 22'd5000000,  // 5 seconds
              EW_GREEN_TIME = 22'd30000000,  // 30 seconds
              EW_YELLOW_TIME = 22'd5000000;  // 5 seconds

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            current_state <= IDLE;
        else
            current_state <= next_state;
    end

    // Timer counter
    always @(posedge clk or posedge reset) begin
        if (reset)
            timer <= 22'b0;
        else if (current_state == NS_GREEN)
            timer <= (next_state == NS_GREEN) ? timer + 1 : 0;
        else if (current_state == NS_YELLOW)
            timer <= (next_state == NS_YELLOW) ? timer + 1 : 0;
        else if (current_state == EW_GREEN)
            timer <= (next_state == EW_GREEN) ? timer + 1 : 0;
        else if (current_state == EW_YELLOW)
            timer <= (next_state == EW_YELLOW) ? timer + 1 : 0;
        else
            timer <= 0;
    end

    // Next state logic
    always @(*) begin
        case (current_state)
            IDLE: next_state = NS_GREEN;
            NS_GREEN: 
                if (timer >= NS_GREEN_TIME)
                    next_state = NS_YELLOW;
                else
                    next_state = NS_GREEN;
            NS_YELLOW:
                if (timer >= NS_YELLOW_TIME)
                    next_state = EW_GREEN;
                else
                    next_state = NS_YELLOW;
            EW_GREEN:
                if (timer >= EW_GREEN_TIME)
                    next_state = EW_YELLOW;
                else
                    next_state = EW_GREEN;
            EW_YELLOW:
                if (timer >= EW_YELLOW_TIME)
                    next_state = NS_GREEN;
                else
                    next_state = EW_YELLOW;
            default: next_state = IDLE;
        endcase
    end

    // Output logic
    always @(*) begin
        case (current_state)
            NS_GREEN: begin
                ns_light = 3'b001;  // Green
                ew_light = 3'b100;  // Red
            end
            NS_YELLOW: begin
                ns_light = 3'b010;  // Yellow
                ew_light = 3'b100;  // Red
            end
            EW_GREEN: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b001;  // Green
            end
            EW_YELLOW: begin
                ns_light = 3'b100;  // Red
                ew_light = 3'b010;  // Yellow
            end
            default: begin  // IDLE state
                ns_light = 3'b100;  // Red
                ew_light = 3'b100;  // Red
            end
        endcase
    end

endmodule

// Testbench for the traffic light controller
module tb_traffic_light_fsm;
    reg clk, reset;
    wire [2:0] ns_light, ew_light;
    
    traffic_light_fsm uut (
        .clk(clk),
        .reset(reset),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );
    
    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10 time units period
    end
    
    // Test sequence
    initial begin
        $display("Time, NS_Light, EW_Light");
        $monitor("%0t, NS=%b, EW=%b", $time, ns_light, ew_light);
        
        reset = 1;
        #20;
        reset = 0;
        
        // Run simulation for a while to see state transitions
        #2000;
        $finish;
    end
endmodule