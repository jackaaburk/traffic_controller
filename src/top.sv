//////////////////////////////////////////////////////////////////////////////////
// Engineer: Joseph Burkholder
// 
// Create Date: 11/26/2026 11:33:08 AM
// Design Name: Traffic Contoller Top.sv
// Module Name: top.sv
// Project Name: Traffic Controller
// Target Devices: Arty A7 100T
// Tool Versions: Vivado 2026.1
// Reset Behavior: Resets tick and state on release (active high, button signal)
//
//////////////////////////////////////////////////////////////////////////////////

`timescale 1ns / 1ps

module top (
    input  logic       clk100,
    input  logic [3:0] btn,
    output logic       led0_r, led0_g, led0_b,   // north/south light
    output logic       led1_r, led1_g, led1_b,   // east/west light
    output logic [3:0] led                        // green LEDs
);
    // reset button
    logic [1:0] rst_sync = 2'b00;
    always_ff @(posedge clk100) rst_sync <= {rst_sync[0], btn[0]};

    logic rst;
    assign rst = rst_sync[1];

    logic [2:0] ns, ew;   // {red, yellow, green}
    logic       tick;

    traffic_controller #(
        .CLK_HZ(100_000_000),
        .GREEN_S(5),
        .YELLOW_S(2),
        .RED_S(1)
    ) u_ctrl (
        .clk(clk100), .rst(rst), .ns(ns), .ew(ew), .tick(tick)
    );

    assign led0_r = ns[2];
    assign led0_g = ns[0];
    assign led0_b = ns[1];

    assign led1_r = ew[2];
    assign led1_g = ew[0];
    assign led1_b = ew[1];

    // heartbeat on LED
    logic hb = 1'b0;
    always_ff @(posedge clk100) if (tick) hb <= ~hb;
    assign led = {3'b000, hb};
endmodule