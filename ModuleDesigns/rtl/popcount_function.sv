`timescale 1ns/1ps

module popcount_function #(
  parameter int N = 8
) (
  input  logic [N-1:0]           x,
  output logic [$clog2(N+1)-1:0] count
);
  function automatic logic [$clog2(N+1)-1:0] popcount(input logic [N-1:0] v);
    automatic logic [$clog2(N+1)-1:0] sum;
    sum = '0;
    for (int i =0; i < N; i++) begin
	    sum = sum+v[i];
    end
    popcount = sum;
  endfunction

  always_comb count = popcount(x);

endmodule
