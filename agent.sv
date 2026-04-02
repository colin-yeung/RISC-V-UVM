class alu_agent extends uvm_agent; 
  
	`uvm_component_utils(alu_agent)

	alu_driver driver;
	alu_monitor monitor;
	alu_sequencer sequencer;

	// Constructor to build testing hierarchy
	function new(string name = "alu_agent", uvm_component parent);
		super.new(name, parent);
		`uvm_info("AGENT_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("AGENT_CLASS", "BUILD_PHASE", UVM_HIGH)

		driver = alu_driver::type_id::create("driver", this);
		monitor = alu_monitor::type_id::create("monitor", this);
		sequencer = alu_sequencer::type_id::create("sequencer", this);
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("AGENT_CLASS", "CONNECT_PHASE", UVM_HIGH)

		driver.seq_item_port.connect(sequencer.seq_item_export); // Exchange transactions between sequencer and driver
	endfunction: connect_phase

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);	
	endtask: run_phase
  
endclass: alu_agent