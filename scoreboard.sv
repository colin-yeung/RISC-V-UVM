class alu_scoreboard extends uvm_scoreboard; 

	`uvm_component_utils(alu_scoreboard)

	uvm_analysis_imp #(alu_sequence_item, alu_scoreboard) scoreboard_port;

	alu_sequence_item sequence_items[$];

	// Constructor to build testing hierarchy
	function new(string name = "alu_scoreboard", uvm_component parent);
		super.new(name, parent);
		`uvm_info("SCOREBOARD_CLASS", "CONSTRUCTOR", UVM_HIGH)
	endfunction: new

	// BUILD PHASE
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info("SCOREBOARD_CLASS", "BUILD_PHASE", UVM_HIGH)

		scoreboard_port = new("scoreboard_port", this);
	endfunction: build_phase

	// CONNECT PHASE
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
		`uvm_info("SCOREBOARD_CLASS", "CONNECT_PHASE", UVM_HIGH)
	endfunction: connect_phase

	// WRITE METHOD
	function void write(alu_sequence_item sequence_item);
		sequence_items.push_back(sequence_item);
	endfunction: write

	// RUN PHASE (a task since there can be timing statements)
	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info("SCOREBOARD_CLASS", "RUN_PHASE", UVM_HIGH)

		forever begin
			alu_sequence_item current_sequence_item;
			wait((sequence_items.size() != 0));
			current_sequence_item = sequence_items.pop_front();
			compare(current_sequence_item);
		end
	endtask: run_phase

	task compare(alu_sequence_item current_sequence_item);
		logic [31:0] expected;
		logic [31:0] actual;

		case(current_sequence_item.op)
			0: expected = current_sequence_item.in1 + current_sequence_item.in2;
			1: expected = current_sequence_item.in1 - current_sequence_item.in2;
			2: expected = current_sequence_item.in1 * current_sequence_item.in2;
			3: expected = current_sequence_item.in1 / 2;
		endcase

		actual = current_sequence_item.out;

		if(actual != expected) begin
			`uvm_error("COMPARE", $sformatf("Transaction failed, actual: %d, expected: %d", actual, expected))
		end
		else begin
			`uvm_info("COMPARE", $sformatf("Transaction passed, actual: %d, expected: %d", actual, expected), UVM_LOW)
		end
	endtask: compare

endclass: alu_scoreboard