module riscv_alu (
	input clk_i,
	input rst_i,
	input stall_i,
	input [3:0] alu_op_i,
	input [31:0] alu_a_i,
	input [31:0] alu_b_i,
	input [7:0] exec_id_i,
	output reg [31:0] alu_p_o,
	output reg [7:0] exec_id_o
);

    always @(posedge clk_i) begin
    	if(rst_i) begin
    		alu_p_o <= 0;
    		exec_id_o <= 0;
    	end
    	else begin
    		exec_id_o <= exec_id_i;
		case (alu_op_i)
		    4'b0000: alu_p_o <= 32'b0;                        // ALU_NONE
		    4'b0001: alu_p_o <= alu_a_i << alu_b_i[4:0];     // ALU_SHIFTL
		    4'b0010: alu_p_o <= alu_a_i >> alu_b_i[4:0];     // ALU_SHIFTR
		    4'b0011: alu_p_o <= $signed(alu_a_i) >>> alu_b_i[4:0]; // ALU_SHIFTR_ARITH
		    4'b0100: alu_p_o <= alu_a_i + alu_b_i;           // ALU_ADD
		    4'b0110: alu_p_o <= alu_a_i - alu_b_i;           // ALU_SUB
		    4'b0111: alu_p_o <= alu_a_i & alu_b_i;           // ALU_AND
		    4'b1000: alu_p_o <= alu_a_i | alu_b_i;           // ALU_OR
		    4'b1001: alu_p_o <= alu_a_i ^ alu_b_i;           // ALU_XOR
		    4'b1010: alu_p_o <= (alu_a_i < alu_b_i) ? 32'b1 : 32'b0; // ALU_LESS_THAN
		    4'b1011: alu_p_o <= ($signed(alu_a_i) < $signed(alu_b_i)) ? 32'b1 : 32'b0; // ALU_LESS_THAN_SIGNED
		    default: alu_p_o <= 32'b0;
		endcase
        end
    end

endmodule
