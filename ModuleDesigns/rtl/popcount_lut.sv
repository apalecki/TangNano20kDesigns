`timescale 1ns/1ps

module popcount_lut #(
  parameter int N = 8
) (
  input  logic [N-1:0]           x,
  output logic [$clog2(N+1)-1:0] count
);
  
  localparam int DEPTH = 1 << N;
  logic [$clog2(N+1)-1:0] lut [0:DEPTH -1];

  initial begin
	  for (int i =0; i< DEPTH; i++) begin
		  automatic int c;
		  c = 0;
		  for (int b = 0; b <N; b++) begin
			  c = c + ((i >> b) & 1);
		  end
		  lut[i] = c[$clog2(N+1) -1:0];
	  end
  end
  
  always_comb count = lut[x];


endmodule
