`include "def.v"
module riscv_exec(clk_i,rst_i,opcode_valid_i,opcode_instr_i,opcode_opcode_i,opcode_pc_i,opcode_rd_idx_i,opcode_ra_idx_i,opcode_rb_idx_i,opcode_ra_operand_i,opcode_rb_operand_i,branch_request_o,branch_pc_o,writeback_idx_o,writeback_squash_o,writeback_value_o,stall_o);
	input wire clk_i;
	input wire rst_i; 
	input wire opcode_valid_i; 
	input wire [57:0] opcode_instr_i; 
	input wire [31:0] opcode_pc_i; 
	input wire [31:0] opcode_opcode_i;
	input wire [3:0] opcode_rd_idx_i; 
	input wire [3:0] opcode_ra_idx_i; 
	input wire [3:0] opcode_rb_idx_i; 
	input wire [31:0] opcode_ra_operand_i; 
	input wire [31:0] opcode_rb_operand_i;
	output wire branch_request_o;
	output wire [31:0] branch_pc_o;
	output wire [31:0] opcode_opcode_o;
	output reg [3:0] writeback_idx_o;
	output wire [31:0] writeback_value_o;
	output reg writeback_squash_o;
	output reg stall_o; 
	
	
	reg [31:0] alu_input_a_r;
	reg [31:0] alu_input_b_r;
	reg [31:0] pc_i;
	 reg [31:0] imm_r;
	reg branch_valid;
	reg [3:0] alu_op_func;
	reg [3:0] alu_pc_func;
	reg branch_not;  // Make branch valid of condition not met
	reg unify_alu;  // Combines two ALUs to make one unit, which can support three operand operations
	wire [31:0] alu_op_mux;
	//wire zero_flag;
	
	wire [31:0] alu_op_res;
	wire [31:0] alu_pc_res;
	wire [31:0] imm = {18'b0,opcode_opcode_i[31],opcode_opcode_i[7],opcode_opcode_i[30:25],opcode_opcode_i[11:8]};
	
	
	
	
	riscv_alu op_alu
	(
	.alu_op_i(alu_op_func),
	.alu_a_i(alu_input_a_r),
	.alu_b_i(alu_op_mux),
	.alu_p_o(alu_op_res)
	);
	
	riscv_alu pc_alu
	(
	.alu_op_i(alu_pc_func),
	.alu_a_i(pc_i),
	.alu_b_i(imm_r),
	.alu_p_o(alu_pc_res)
	);
	

	always @(posedge clk_i or posedge rst_i) begin
		if (rst_i) begin
			branch_not <= 1'b0;
			unify_alu <= 1'b0;
			stall_o <= 1'b0;
	    		writeback_squash_o <= 1'b0;
			alu_op_func <= 4'b0000;
			alu_pc_func <= 4'b0000;
			branch_valid <= 1'b0;
		end
		else begin
			opcode_opcode_o <= opcode_opcode_i;
			unify_alu <= 1'b0;
			branch_not <= 1'b0;
			alu_pc_func <= 4'b0000;
			imm_r <= imm;
			writeback_idx_o <= opcode_rd_idx_i;
			branch_valid <= 1'b0;
			
			//BRANCH INSTR
			if(~opcode_valid_i) begin
				alu_op_func <= `ALU_NONE;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
		    	end
			else if(opcode_instr_i[`ENUM_INST_BEQ]) begin
				alu_op_func <= 4'b0110;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b1;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_BNE]) begin
				alu_op_func <= 4'b0110;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b0;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_BLT]) begin
				alu_op_func <= 4'b1011;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b1;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_BGE]) begin
				alu_op_func <= 4'b1011;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b0;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_BLTU]) begin
				alu_op_func <= 4'b1010;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b1;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_BGEU]) begin
				alu_op_func <= 4'b1010;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b0;
				branch_valid <= 1'b1;
			end
			
			
			//JAL and JALI
			else if(opcode_instr_i[`ENUM_INST_JAL]) begin
				alu_op_func <= 4'b0100;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_pc_i;
				alu_input_b_r <= 32'h00000004;
				pc_i <= opcode_pc_i;
				branch_not <= 1'b0;
				branch_valid <= 1'b1;
			end
			else if(opcode_instr_i[`ENUM_INST_JALR]) begin
				alu_op_func <= 4'b0100;
				alu_pc_func <= 4'b0100;
				alu_input_a_r <= opcode_pc_i;
				alu_input_b_r <= 32'h00000004;
				pc_i <= opcode_ra_operand_i;
				branch_not <= 1'b0;
				branch_valid <= 1'b1;
			end
			
			
			
			//LUI and AUIPC
			else if(opcode_instr_i[`ENUM_INST_LUI]) begin
				alu_op_func <= 4'b0001;
				alu_input_a_r <= imm;
				alu_input_b_r <= 32'h0000000c;
			end
			else if(opcode_instr_i[`ENUM_INST_AUIPC]) begin
				unify_alu <= 1'b1;
				alu_pc_func <= 4'b0001;
				alu_op_func <= 4'b0100;
				alu_input_a_r <= opcode_pc_i;
				imm_r <= 32'h0000000c;
				pc_i <= imm;
			end
			
			
			
			//ALU INSTR
			else if (opcode_instr_i[`ENUM_INST_AND]) begin
			    alu_op_func <= `ALU_ADD;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_ANDI]) begin
			    alu_op_func <= `ALU_AND;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_ADDI]) begin
			    alu_op_func <= `ALU_ADD;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_SUB]) begin
			    alu_op_func <= `ALU_SUB;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			    else if (opcode_instr_i[`ENUM_INST_OR]) begin
			    alu_op_func <= `ALU_OR;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_ORI]) begin
			    alu_op_func <= `ALU_OR;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			    else if (opcode_instr_i[`ENUM_INST_XOR]) begin
			    alu_op_func <= `ALU_XOR;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_XORI]) begin
			    alu_op_func <= `ALU_XOR;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_SLL]) begin
			    alu_op_func <= `ALU_SHIFTL;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_SLLI]) begin
			    alu_op_func <= `ALU_SHIFTL;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_SRL]) begin
			    alu_op_func <= `ALU_SHIFTR;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_SRLI]) begin
			    alu_op_func <= `ALU_SHIFTR;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_SRA]) begin
			    alu_op_func <= `ALU_SHIFTR_ARITH;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			end
			else if (opcode_instr_i[`ENUM_INST_SRAI]) begin
			    alu_op_func <= `ALU_SHIFTR_ARITH;
			    alu_input_a_r <= opcode_ra_operand_i;
			    alu_input_b_r <= imm;
			end
			else if (opcode_instr_i[`ENUM_INST_SLT]) begin
			    alu_op_func <= `ALU_LESS_THAN_SIGNED;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
			    
			end
			else if (opcode_instr_i[`ENUM_INST_SLTU]) begin
			    alu_op_func <= `ALU_LESS_THAN;
			    alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;            
			end  
			
			
			else begin
				alu_op_func <= `ALU_NONE;
				alu_input_a_r <= opcode_ra_operand_i;
				alu_input_b_r <= opcode_rb_operand_i;
		    	end
		end
			
	end
	//assign zero_flag = |alu_op_res;
	assign alu_op_mux = unify_alu ? alu_pc_res:alu_input_b_r;
	assign branch_pc_o = alu_pc_res;
	assign branch_request_o = ((|alu_op_res)^(branch_not))&(branch_valid);
	assign writeback_value_o = alu_op_res;
	
	
endmodule
