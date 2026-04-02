// Object class

class alu_sequence extends uvm_sequence#(alu_sequence_item);
  
        `uvm_object_utils(alu_sequence)

        function new (string name = "");
                super.new(name);
        endfunction: new

        // Task 
        task body();
                `uvm_info("SEQUENCE", "Body Task", UVM_HIGH)

                // Generate 20 randomized test cases + send to ALU
                repeat(100) begin
                        req = alu_sequence_item::type_id::create("req");
                        start_item(req);  

                        if (!req.randomize()) begin
                                `uvm_error("SEQUENCE", "Randomize failed.");
                        end

                        finish_item(req);
                end
        endtask: body
  
endclass: alu_sequence