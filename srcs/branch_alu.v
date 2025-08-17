
module branch_alu (
	input clk_i,
	input rst_i,
	input stall_i,
	input [2:0] alu_op_i,
	input [31:0] alu_a_i,
	input [31:0] alu_b_i,
	input [7:0] exec_id_i,
	output wire branch_taken,
	output reg [7:0] exec_id_o
);
	reg alu_res;
    always @(posedge clk_i) begin
    	if(rst_i) begin
    		alu_res <= 0;
    		exec_id_o <= 0;
    	end
    	else begin
    		exec_id_o <= exec_id_i;
		case (alu_op_i[2:1])
		    2'b00: alu_res <= (alu_a_i - alu_b_i == 0) ? 1 : 0;           // ALU_SUB
		    2'b10: alu_res <= (alu_a_i < alu_b_i) ? 1 : 0; // ALU_LESS_THAN
		    2'b11: alu_res <= ($signed(alu_a_i) < $signed(alu_b_i)) ? 1 : 0; // ALU_LESS_THAN_SIGNED
		    default: alu_res <= 1'b0; //ALU NONE
		endcase
        end
    end
    assign branch_taken = alu_op_i[0] ^ alu_res;

endmodule
