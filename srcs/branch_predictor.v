module branch_predictor(
	input wire clk_i,
	input wire rst_i,
	input wire stall_i,
	
	input [31:0] branch_instr1,
	input [31:0] branch_instr2,
	input [7:0] branch_id1,
	input [7:0] branch_id2,
	input [7:0] pc_i,
	
	output [7:0] reg pc_o,
	output reg take_branch);
	
	reg [255:0] bht [9:0]
	always @(posedge clk_i) begin
		if(rst_i) begin
			pc_o <= 0;
			take_branch <= 0;
		end
		else begin
			
		
