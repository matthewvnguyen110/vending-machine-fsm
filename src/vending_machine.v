`timescale 1ns/1ps

module vending_machine(
    input clk,
    input reset,
    input nickel,
    input dime,
    input quarter,
    output reg dispense,
    output reg change,
    output reg [2:0] state
);

parameter S0  = 3'b000;
parameter S5  = 3'b001;
parameter S10 = 3'b010;
parameter S15 = 3'b011;
parameter S20 = 3'b100;

// State transition logic
always @(posedge clk) begin
    if (reset) begin
        state <= S0;
        dispense <= 0;
        change <= 0;
    end
    else begin
        // Default outputs every clock cycle
        dispense <= 0;
        change <= 0;

        case (state)

            S0: begin
                if (nickel) begin
                    state <= S5;
                end
                else if (dime) begin
                    state <= S10;
                end
                else if (quarter) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 0;
                end
            end

            S5: begin
                if (nickel) begin
                    state <= S10;
                end
                else if (dime) begin
                    state <= S15;
                end
                else if (quarter) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 1;
                end
            end

            S10: begin
                if (nickel) begin
                    state <= S15;
                end
                else if (dime) begin
                    state <= S20;
                end
                else if (quarter) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 1;
                end
            end

            S15: begin
                if (nickel) begin
                    state <= S20;
                end
                else if (dime) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 0;
                end
                else if (quarter) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 1;
                end
            end

            S20: begin
                if (nickel) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 0;
                end
                else if (dime) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 1;
                end
                else if (quarter) begin
                    state <= S0;
                    dispense <= 1;
                    change <= 1;
                end
            end

            default: begin
                state <= S0;
                dispense <= 0;
                change <= 0;
            end

        endcase
    end
end

endmodule