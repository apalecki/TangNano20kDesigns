`timescale 1ns/1ps

module quant_relu #(
  parameter int W_ACC = 16,
  parameter int W_Y   = 8,
  parameter int SHIFT = 4,
  parameter bit RELU  = 1'b1
) (
  input  logic signed [W_ACC-1:0] acc,
  output logic signed [W_Y-1:0]   y
);


// Adding a bit of headroom because rounding up can push 
// the value of what W_ACC can represent
logic signed [W_ACC:0] rounded;
logic signed [W_ACC:0] clamped;

localparam signed [W_ACC:0] MAX_Y = (1 <<< (W_Y-1)) -1;
localparam signed [W_ACC:0] MIN_Y = -(1 <<< (W_Y-1));

always_comb begin

	// Start bankers rounding
	if (SHIFT == 0) begin
		rounded = {acc[W_ACC-1], acc};
	end else begin
		automatic logic signed [W_ACC-1:0] q_floor;
		automatic logic [W_ACC-1:0] rem;
		automatic logic [W_ACC-1:0] half;
		
		// floor(acc / 2^shift)
		q_floor = acc >>> SHIFT;
		// fractional remainder
		rem = acc & ((1 << SHIFT) - 1);
		// .5 point
		half = 1 << (SHIFT - 1);
		
		// if more than half then round up
		if (rem > half)
			rounded = (W_ACC+1)'(q_floor + 1);
		else if (rem < half) // if less than half then round down
			rounded = (W_ACC+1)'(q_floor);
		else
			rounded = q_floor[0] ? (W_ACC+1)'(q_floor + 1) : (W_ACC+1)'(q_floor); // if .5 then find the even #
	end
	
	// Start clamping
	if ( rounded > MAX_Y)
		clamped = MAX_Y;
	else if (rounded < MIN_Y)
		clamped = MIN_Y;
	else
		clamped = rounded;

	// Start ReLU
	if (RELU && clamped <0)
		y = '0;
	else
		y = clamped[W_Y-1:0];
end

endmodule
