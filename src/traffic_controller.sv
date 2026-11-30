`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Joseph Burkholder
// 
// Create Date: 11/26/2026 02:33:08 AM
// Design Name: Traffic Contoller Main Function and Clock
// Module Name: traffic_controller
// Project Name: Traffic Controller
// Target Devices: Arty A7 100T
// Tool Versions: Vivado 2026.1
// Description: Traffic Controller and Tick Gen Module
// Reset Behavior: Resets tick and state on release (active high, button signal)
//
//////////////////////////////////////////////////////////////////////////////////


module tick_gen #(
    parameter integer CLK_HZ = 100_000_000
)(
    input  wire clk,
    input  wire rst,
    output reg  tick
);
    reg [$clog2(CLK_HZ)-1:0] cnt;

    always @(posedge clk) begin
        if (rst) begin
            cnt  <= 0;
            tick <= 1'b0;
        end else if (cnt == CLK_HZ - 1) begin
            cnt  <= 0;
            tick <= 1'b1;
        end else begin
            cnt  <= cnt + 1;
            tick <= 1'b0;
        end
    end
endmodule

// Traffic light, light outputs are {red, yellow, green}
module traffic_controller #(
    parameter int CLK_HZ   = 100_000_000,
    parameter int GREEN_S  = 5,
    parameter int YELLOW_S = 2,
    parameter int RED_S    = 1
)(
    input  logic clk,
    input  logic rst,
    output logic [2:0] ns,
    output logic [2:0] ew,
    output logic tick
);
    tick_gen #(.CLK_HZ(CLK_HZ)) u_tick (.clk(clk), .rst(rst), .tick(tick));

    typedef enum logic [2:0] {
        NS_GREEN,
        NS_YELLOW,
        RED_A,
        EW_GREEN,
        EW_YELLOW,
        RED_B
    } state_t;

    state_t state, next_state;
    logic [7:0] count;
    logic [7:0] limit;

    // state duration
    always_comb begin
        case (state)
            NS_GREEN,  EW_GREEN: limit = 8'(GREEN_S);
            NS_YELLOW, EW_YELLOW: limit = 8'(YELLOW_S);
            default: limit = 8'(RED_S);
        endcase
    end

    // next state
    always_comb begin
        case (state)
            NS_GREEN: next_state = NS_YELLOW;
            NS_YELLOW: next_state = RED_A;
            RED_A: next_state = EW_GREEN;
            EW_GREEN: next_state = EW_YELLOW;
            EW_YELLOW: next_state = RED_B;
            RED_B: next_state = NS_GREEN;
            default: next_state = RED_B;
        endcase
    end

    logic done;
    assign done = tick && (count == limit - 8'd1);

    // state reg and timer
    always_ff @(posedge clk) begin
        if (rst) begin
            state <= RED_B;     // start all-red, then NS gets green
            count <= '0;
        end else if (done) begin
            state <= next_state;
            count <= '0;
        end else if (tick) begin
            count <= count + 1'b1;
        end
    end

    // moore machine
    always_comb begin
        ns = 3'b100;    // default: red
        ew = 3'b100;
        case (state)
            NS_GREEN: ns = 3'b001;
            NS_YELLOW: ns = 3'b010;
            EW_GREEN: ew = 3'b001;
            EW_YELLOW: ew = 3'b010;
            default: ;
        endcase
    end
endmodule