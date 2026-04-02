class alu_monitor extends uvm_monitor; 
  
	`uvm_component_utils(alu_monitor)

	virtual alu_interface vif_monitor;
	alu_sequence_item sequence_item;

	uvm_analysis_port #(alu_sequence_item) monitor_port;

	// Constructor to build testing hierarchy
	function new(string name = "alu_monitor", uvm_component parent);
		super.new(name, parent);
		`uvm_info("MONITOR_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("MONITOR_CLASS", "BUILD_PHASE", UVM_HIGH)

		monitor_port = new("monitor_port", this);

		// Get the interface from database for use in driver
		if(!(uvm_config_db #(virtual alu_interface)::get(this, "*", "vif", vif_monitor))) begin
			`uvm_error("MONITOR_CLASS", "Failed to get interface from database")
		end
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("MONITOR_CLASS", "CONNECT_PHASE", UVM_HIGH)
	endfunction: connect_phase

	// WRITE PHASE
	function void write(alu_sequence_item, sequence_item);

	endfunction: write

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info("MONITOR_CLASS", "RUN_PHASE", UVM_HIGH)

		forever begin
			@(vif_monitor.in1 or vif_monitor.in2 or vif_monitor.op);
			sequence_item = alu_sequence_item::type_id::create("sequence_item");

			// Sample inputs and outputs
			sequence_item.in1 = vif_monitor.in1;
			sequence_item.in2 = vif_monitor.in2;
			sequence_item.op = vif_monitor.op;
			sequence_item.out = vif_monitor.out;

			// Send results to scoreboard
			monitor_port.write(sequence_item);
		end
	endtask: run_phase
  
endclass: alu_monitor