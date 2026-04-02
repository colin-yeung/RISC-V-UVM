class alu_test extends uvm_test; 
  
	`uvm_component_utils(alu_test)

	alu_env env;
	alu_sequence seq; 

	// Constructor to build testing hierarchy
	function new(string name = "alu_test", uvm_component parent);
		super.new(name, parent);
		`uvm_info("TEST_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("TEST_CLASS", "BUILD_PHASE", UVM_HIGH)

		env = alu_env::type_id::create("env", this);
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("TEST_CLASS", "CONNECT_PHASE", UVM_HIGH)
	endfunction: connect_phase

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);

		`uvm_info("TEST_CLASS", "RUN_PHASE", UVM_HIGH)

		phase.raise_objection(this);
		seq = alu_sequence::type_id::create("seq"); // Test the sequence
		seq.start(env.agent.sequencer);
		phase.drop_objection(this);
	endtask: run_phase
  
endclass: alu_test