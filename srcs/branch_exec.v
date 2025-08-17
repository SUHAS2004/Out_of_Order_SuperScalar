module branch_alu(
	input wire [7:0] instr_id,
	input wire [31:0] operand_a,
	input wire [31:0] operand_b,
	input wire [2:0] operation,
	output wire branch_taken,
	output wire [7:0] instr_id
	);
	
	wire alu_res;
	
	riscv_alu op_alu
	(
	.alu_op_i(alu_op_func),
	.alu_a_i(operand_a),
	.alu_b_i(operand_b),
	.alu_p_o(alu_op_res)
	);
	
