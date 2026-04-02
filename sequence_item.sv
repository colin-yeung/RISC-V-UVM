// Object class

class alu_sequence_item extends uvm_sequence_item; 
  
	`uvm_object_utils(alu_sequence_item)

	function string convert2string;
		return $sformatf("in1=%d, in2=%d, op=%b", in1, in2, op);
	endfunction

	// Instantiations - randomized inputs 
	rand logic [11:0] in1, in2;
	rand logic [1:0]  op; 
	logic [31:0] out;

	// Default Constraints
	constraint c_in1 {in1 inside {[0:(2**32)-1]};}
	constraint c_in2 {in2 inside {[0:(2**32)-1]};}
	constraint c_op {op inside {[2'b00:2'b11]};}

	// Constructor
	function new (string name = "");
		super.new(name);
	endfunction: new
  
endclass: alu_sequence_item

