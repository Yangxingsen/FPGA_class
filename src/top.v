// Top-level: use a blink tick to shift a rotating 8-bit LED pattern
module top (
  input  wire clk,
  input  wire rst_n,
  output reg [7:0] leds
);

  // Small internal tick - parameter WIDTH selects blink speed
  wire tick;
  // For a 12 MHz board clock, WIDTH=23 gives about ~0.7s toggle -> visible rotation
  blink #(.WIDTH(23)) u_blink (.clk(clk), .rst_n(rst_n), .out(tick));

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      leds <= 8'b00000001;
    end else begin
      if (tick) begin
        leds <= {leds[6:0], leds[7]}; // rotate right
      end
    end
  end

endmodule
