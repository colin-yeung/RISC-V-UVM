class alu_sequencer extends uvm_sequencer#(alu_sequence_item); // parameter to know what sequence item is used
  
	`uvm_component_utils(alu_sequencer)

	// Constructor to build testing hierarchy
	function new(string name = "alu_sequencer", uvm_component parent);
		super.new(name, parent);
		`uvm_info("SEQUENCER_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("SEQUENCER_CLASS", "BUILD_PHASE", UVM_HIGH)
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("SEQUENCER_CLASS", "CONNECT_PHASE", UVM_HIGH)
	endfunction: connect_phase
  
endclass: alu_sequencer