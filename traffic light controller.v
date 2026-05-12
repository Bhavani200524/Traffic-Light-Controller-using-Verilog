module traffic_light_controller (
    input clk,
    input reset,
    output reg red,
    output reg yellow,
    output reg green
);

    // State encoding using parameters
    parameter S_RED    = 2'b00;
    parameter S_GREEN  = 2'b01;
    parameter S_YELLOW = 2'b10;

    reg [1:0] state, next_state;
    reg [3:0] timer; // internal countdown timer

    // Sequential logic: state update + timer
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            state <= S_RED;
            timer <= 4; // start with 4 cycles of RED
        end else begin
            if (timer == 0) begin
                state <= next_state;
                case (next_state)
                    S_RED:    timer <= 4; // red lasts 4 cycles
                    S_GREEN:  timer <= 6; // green lasts 6 cycles
                    S_YELLOW: timer <= 2; // yellow lasts 2 cycles
                endcase
            end else begin
                timer <= timer - 1;
            end
        end
    end

    // Next-state logic
    always @(*) begin
        case (state)
            S_RED:    next_state = S_GREEN;
            S_GREEN:  next_state = S_YELLOW;
            S_YELLOW: next_state = S_RED;
            default:  next_state = S_RED;
        endcase
    end

    // Output logic
    always @(*) begin
        red    = (state == S_RED);
        green  = (state == S_GREEN);
        yellow = (state == S_YELLOW);
    end

endmodule