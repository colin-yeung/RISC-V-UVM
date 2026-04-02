// Signals interface with UVM testbench
interface alu_interface ();
  
        logic [11:0] in1, in2;
        logic [1:0]  op;
        logic [31:0] out;

endinterface