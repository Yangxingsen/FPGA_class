// Simple blink: divide the input clock by (2 * PERIOD) and toggle out
module blink #(
  parameter WIDTH = 24 // counter width — adjust to change blink rate
) (
  input  wire clk,
  input  wire rst_n,
  output reg  out
);

  reg [WIDTH-1:0] cnt;

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      cnt <= {WIDTH{1'b0}};
      out <= 1'b0;
    end else begin
      cnt <= cnt + 1'b1;
      if (cnt == {WIDTH{1'b1}}) begin
        cnt <= {WIDTH{1'b0}};
        out <= ~out;
      end
    end
  end

endmodule
