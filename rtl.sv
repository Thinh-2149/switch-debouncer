module circuit(input logic clk, reset, raw_sample,
 input logic [3:0] threshold, output logic filtered,
 output logic [3:0] pending);
 wire [3:0] stable_count = threshold < 2 ? 4'd2 : threshold > 8 ? 4'd8 : threshold;
 always @(posedge clk) begin
  if (reset) begin filtered <= 0; pending <= 0; end
  else if (raw_sample == filtered) pending <= 0;
  else if (pending + 1 >= stable_count) begin filtered <= raw_sample; pending <= 0; end
  else pending <= pending + 1'b1;
 end
endmodule
