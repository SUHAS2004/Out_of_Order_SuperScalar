module read_reg(
	input wire clk_i, //comes from rs
	input wire rst_i,
	input wire stall_i,
	input wire [56:0] instr_i,

	input wire [31:0] read_operand1, //comes from rename reg files
	input wire [31:0] read_operand2,

	input wire [31:0] readarch_operand1, //comes from arch reg files
	input wire [31:0] readarch_operand2,
	
	output wire [7:0] read_idx1, //goes to rename reg files
	output wire [7:0] read_idx2,
	
	output wire [4:0] readarch_idx1, //goes to arch reg file
	output wire [4:0] readarch_idx2,

	output [31:0] exec_operand1_o, //goes to exec stage
	output [31:0] exec_operand2_o,
	output reg [3:0] exec_operation_o,
	output reg [7:0] exec_id_o

	);
	
	reg arch_rename [1:0];
	
	assign read_idx1 = instr_i[7:0];
	assign read_idx2 = instr_i[15:8];
	assign readarch_idx1 = instr_i[35:31];
	assign readarch_idx2 = instr_i[40:36];
    assign exec_operand1_o = arch_rename[0] ? readarch_operand1:read_operand1;
	assign exec_operand2_o = arch_rename[1] ? readarch_operand2:read_operand2;
	always @(posedge clk_i) begin
		if(rst_i) begin
			exec_operation_o <= 4'b0;
			exec_id_o <= 8'b0;
			arch_rename[0] <= 0;
			arch_rename[1] <= 0;
			//exec_operand1_o <= 0;
			//exec_operand2_o <= 0;
		end
		else begin
			arch_rename [0] <= 0;
			arch_rename [1] <= 0;
			if(instr_i[7:0] == 8'b0) arch_rename[0] <= 1;
			if(instr_i[15:8] == 8'b0) arch_rename[1] <= 1;
			

			
			if(instr_i[31:29] == 0)
				exec_operation_o <= 4'b0100; //for now the alu operation is always set to ADD
			else	
			exec_id_o <= instr_i[55:48];
			
		end
	end
endmodule
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
