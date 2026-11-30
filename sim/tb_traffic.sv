`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Engineer: Joseph Burkholder
// 
// Create Date: 11/30/2026 01:41:13 AM
// Design Name: Traffic Controller Sim
// Module Name: tb_traffic
// Project Name: Traffic Controller
// Target Devices: Arty A7 100T
// Tool Versions: Vivado 2026.1
//////////////////////////////////////////////////////////////////////////////////


`timescale 1ns / 1ps

module tb_traffic;
    logic       clk = 1'b0;
    logic       rst = 1'b1;
    logic [2:0] ns, ew;
    logic       tick;

    traffic_controller #(
        .CLK_HZ(100),   // 100 clocks = 1 simulated second
        .GREEN_S(5), .YELLOW_S(2), .RED_S(1)
    ) dut (
        .clk(clk), .rst(rst), .ns(ns), .ew(ew), .tick(tick)
    );

    always #5 clk = ~clk;   // 100 MHz

    // Safety check: both directions must never be green at once
    always @(posedge clk)
        assert (!(ns[0] && ew[0]))
            else $error("Both directions green at %0t", $time);

    initial begin
        #100 rst = 1'b0;
        #(10 * 100 * 40);   // run about 40 simulated seconds
        $display("Simulation finished");
        $finish;
    end
endmodule