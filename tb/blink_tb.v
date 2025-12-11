`timescale 1ns/1ps
module tb;
  reg clk = 0;
  reg rst_n = 0;
  wire [7:0] leds;

  // Instantiate top with a fast simulation clock
  top uut (.clk(clk), .rst_n(rst_n), .leds(leds));

  // 50 MHz simulation clock (period 20ns)
  always #10 clk = ~clk;

  initial begin
    $dumpfile("waves.vcd");
    $dumpvars(0, tb);

    // reset
    rst_n = 0;
    #50;
    rst_n = 1;

    // Run for some time to observe rotations
    #200000; // adjust as needed

    // Print a few LED snapshots
    $display("LEDs sample: %b", leds);

    $finish;
  end

endmodule
