// Code your testbench here
// or browse Examples
module and_gate_tb;
  reg a, b;
  wire y;
  
  and_gate dut(.a(a), .b(b), .y(y));
  
  initial begin
    a = 1'b0; b = 1'b0;
    #100 a = 1'b0; b = 1'b1;
    #130 a = 1'b1; b = 1'b0;
    #80 a = 1'b1; b = 1'b1;
  end
  
  initial begin
    $dumpfile("waveform.vcd");
    $dumpvars(0, and_gate_tb);
  end
endmodule