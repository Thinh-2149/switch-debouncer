`timescale 1ns/1ps
module test;
 logic clk=0,reset,raw_sample; logic [3:0] threshold; wire filtered; wire [3:0] pending;
 circuit dut(.*);
 logic [10:0] cases [0:146];
 logic [4:0] expected;
 integer i, trace;
 initial begin
  $readmemh("vectors.hex", cases);
  $dumpfile("trace.vcd"); $dumpvars(0, test);
  trace=$fopen("trace.tsv","w");
  if (!trace) $fatal(1,"Cannot open trace.tsv");
  $fdisplay(trace,"cycle\tinputs\toutputs");
  for(i=0;i<147;i=i+1) begin
   {reset,raw_sample,threshold,expected}=cases[i];
   #5; clk=1; #5;
   if ({filtered,pending} !== expected)
    $fatal(1,"Vector %0d: expected %h got %h",i,expected,{filtered,pending});
   $fdisplay(trace,"%0d\t%h\t%h",i,{reset,raw_sample,threshold},{filtered,pending});
   clk=0;
  end
  $fclose(trace); $display("PASS: 147 vectors"); $finish;
 end
endmodule
