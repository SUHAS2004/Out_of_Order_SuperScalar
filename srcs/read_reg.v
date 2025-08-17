module read_reg(
	input wire clk_i, //comes from rs
	input wire rst_i,
	input wire stall_i,
	input wire [56:0] instr1_i,
	input wire [56:0] instr2_i,
	input wire [56:0] instr3_i,
	input wire [56:0] instr4_i,
	
	input wire [31:0] read1_operand1, //comes from rename reg files
	input wire [31:0] read1_operand2,
	input wire [31:0] read2_operand1,
	input wire [31:0] read2_operand2,
	input wire [31:0] read3_operand1,
	input wire [31:0] read3_operand2,
	input wire [31:0] read4_operand1,
	input wire [31:0] read4_operand2,
	
	input wire [31:0] readarch1_operand1, //comes from arch reg files
	input wire [31:0] readarch1_operand2,
	input wire [31:0] readarch2_operand1,
	input wire [31:0] readarch2_operand2,
	input wire [31:0] readarch3_operand1,
	input wire [31:0] readarch3_operand2,
	input wire [31:0] readarch4_operand1,
	input wire [31:0] readarch4_operand2,
	
	output wire [7:0] read1_idx1, //goes to reg files
	output wire [7:0] read1_idx2,
	output wire [7:0] read2_idx1,
	output wire [7:0] read2_idx2,
	output wire [7:0] read3_idx1,
	output wire [7:0] read3_idx2,
	output wire [7:0] read4_idx1,
	output wire [7:0] read4_idx2,
	
	
	
	output wire [31:0] exec1_operand1_o, //goes to exec stage
	output wire [31:0] exec1_operand2_o,
	output reg [3:0] exec1_operation_o,
	output wire [31:0] exec2_operand1_o,
	output wire [31:0] exec2_operand2_o,	
	output reg [3:0] exec2_operation_o,
	output wire [31:0] exec3_operand1_o,
	output wire [31:0] exec3_operand2_o,
	output reg [3:0] exec3_operation_o,
	output wire [31:0] exec4_operand1_o,
	output wire [31:0] exec4_operand2_o,
	output reg [3:0] exec4_operation_o,
	output reg [7:0] exec1_id_o,
	output reg [7:0] exec2_id_o,
	output reg [7:0] exec3_id_o,
	output reg [7:0] exec4_id_o
	
	
	);
	
	
	reg [1:0] arch_rename [1:0];
	
	assign read1_idx1 = instr1_i[7:0];
	assign read1_idx2 = instr1_i[15:8];
	assign read2_idx1 = instr2_i[7:0];
	assign read2_idx2 = instr2_i[15:8];
	assign read3_idx1 = instr3_i[7:0];
	assign read3_idx2 = instr3_i[15:8];
	assign read4_idx1 = instr4_i[7:0];
	assign read4_idx2 = instr4_i[15:8];
	
	assign exec1_operand1_o = arch_rename[0] ? read1_operand1:readarch1_operand1;
	assign exec1_operand2_o = arch_rename[0] ? read1_operand2:readarch1_operand2;
	assign exec2_operand1_o = arch_rename[0] ? read2_operand1:readarch2_operand1;
	assign exec2_operand2_o = arch_rename[0] ? read2_operand2:readarch2_operand2;
	assign exec3_operand1_o = arch_rename[0] ? read3_operand1:readarch3_operand1;
	assign exec3_operand2_o = arch_rename[0] ? read3_operand2:readarch3_operand2;
	assign exec4_operand1_o = arch_rename[0] ? read4_operand1:readarch4_operand1;
	assign exec4_operand2_o = arch_rename[0] ? read4_operand2:readarch4_operand2;
	
	
	
	always @(posedge clk_i) begin
		if(rst_i) begin
            arch_rename[0] = 0;
			exec1_operation_o <= 0;
			exec1_id_o <= 0;
			arch_rename[1] = 0;
			exec2_operation_o <= 0;
			exec2_id_o <= 0;
			arch_rename[2] = 0;
			exec3_operation_o <= 0;
			exec3_id_o <= 0;
			arch_rename[3] = 0;
			exec4_operation_o <= 0;
			exec4_id_o <= 0;
		end
		else begin
			if(instr1_i[7:0] == 8'b0) arch_rename[2'b00][0] <= 1;
			if(instr1_i[15:8] == 8'b0) arch_rename[2'b00][1] <= 1;
			if(instr2_i[7:0] == 8'b0) arch_rename[2'b01][0] <= 1;
			if(instr2_i[15:8] == 8'b0) arch_rename[2'b01][1] <= 1;
			if(instr3_i[7:0] == 8'b0) arch_rename[2'b10][0] <= 1;
			if(instr3_i[15:8] == 8'b0) arch_rename[2'b10][1] <= 1;
			if(instr4_i[7:0] == 8'b0) arch_rename[2'b11][0] <= 1;
			if(instr4_i[15:8] == 8'b0) arch_rename[2'b11][1] <= 1;
			
			exec1_operation_o <= 4'b0; //for now the alu operation is always set to ADD
			exec1_id_o <= instr1_i[55:48];
			exec2_operation_o <= 4'b0;
			exec2_id_o <= instr2_i[55:48];
			exec3_operation_o <= 4'b0;
			exec3_id_o <= instr3_i[55:48];
			exec4_operation_o <= 4'b0;
			exec4_id_o <= instr4_i[55:48];
			
		end
	end
endmodule
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
