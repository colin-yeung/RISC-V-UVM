class alu_driver extends uvm_driver#(alu_sequence_item); // parameter to know what sequence item is used
  
	`uvm_component_utils(alu_driver)

	virtual alu_interface vif_driver;
	alu_sequence_item sequence_item;

	// Constructor to build testing hierarchy
	function new(string name = "alu_driver", uvm_component parent);
		super.new(name, parent);
		`uvm_info("DRIVER_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("DRIVER_CLASS", "BUILD_PHASE", UVM_HIGH)
		
		// Get the interface from database for use in driver
		if(!(uvm_config_db #(virtual alu_interface)::get(this, "*", "vif", vif_driver))) begin
		`uvm_error("DRIVER_CLASS", "Failed to get interface from database")
		end
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("DRIVER_CLASS", "CONNECT_PHASE", UVM_HIGH)
	endfunction: connect_phase

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info("DRIVER_CLASS", "RUN_PHASE", UVM_HIGH)
		
		forever begin
			sequence_item = alu_sequence_item::type_id::create("sequence_item");
			seq_item_port.get_next_item(sequence_item);
			drive(sequence_item);
			seq_item_port.item_done();
		end
	endtask: run_phase

	task drive(alu_sequence_item sequence_item);
		vif_driver.in1 = sequence_item.in1;
		vif_driver.in2 = sequence_item.in2;
		vif_driver.op = sequence_item.op;
		#10;
	endtask: drive
  
endclass: alu_driver