// ALU design
module alu (in1, in2, op, out);
  
         parameter LENGTH = 32;                 //32-bit architecture

        input  logic [11:0]       in1, in2;  	//inputs
        input  logic [1:0]        op;        	//input
        output logic [LENGTH-1:0] out;     	//outputs
    
        always_comb begin
                case(op)
                        2'b00: out = in1 + in2; //ADD
                        2'b01: out = in1 - in2; //SUB
                        2'b10: out = in1 * in2; //MULT
                        2'b11: out = in1 >> 1;	//DIV IN1 BY 2
                        default: out = 'x; 
                endcase
        end
  	
endmodule