`timescale 1ns/1ns

import uvm_pkg::*;
`include "uvm_macros.svh"

//---------------------------------------------------
//  Include files -> from lowest to highest hierarchy
//---------------------------------------------------
`include "interface.sv"
`include "sequence_item.sv"
`include "sequence.sv"
`include "sequencer.sv"
`include "driver.sv"
`include "monitor.sv"
`include "agent.sv"
`include "scoreboard.sv"
`include "env.sv"
`include "test.sv"

module top;

	// Instation of ALU interface in design.sv
	alu_interface dut_interface1();

	// Instantiation of DUT with connections to ALU interface
	// Follows .signal_name_in_DUT(interface.signal_name)
	alu dut1(.in1(dut_interface1.in1),
		.in2(dut_interface1.in2),
		.op(dut_interface1.op),
		.out(dut_interface1.out)
		);

	// Interface into database
	initial begin
		// Place interface into UVM database for use by driver and monitor
		uvm_config_db #(virtual alu_interface)::set(null, "*", "vif", dut_interface1);
	end

	// Start the test
	initial begin
		run_test("alu_test");
	end

	// Dump Waves
	initial begin
		$dumpfile("dump.vcd");
		$dumpvars(0,top);
	end

endmodule: top