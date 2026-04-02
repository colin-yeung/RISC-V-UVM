class alu_env extends uvm_env; 
  
	`uvm_component_utils(alu_env)

	alu_agent agent;
	alu_scoreboard scoreboard; 

	// Constructor to build testing hierarchy
	function new(string name = "alu_env ", uvm_component parent);
		super.new(name, parent);
		`uvm_info("ENV_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("ENV_CLASS", "BUILD_PHASE", UVM_HIGH)

		agent = alu_agent::type_id::create("agent", this);
		scoreboard = alu_scoreboard::type_id::create("scoreboard", this);
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("ENV_CLASS", "CONNECT_PHASE", UVM_HIGH)

		agent.monitor.monitor_port.connect(scoreboard.scoreboard_port);
	endfunction: connect_phase

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
	endtask: run_phase
  
endclass: alu_env 