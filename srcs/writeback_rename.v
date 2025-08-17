module writeback_rename(
	input clk_i,
	input rst_i,
	input stall_i,
	input [31:0] alu_result,
	input [7:0] exec_id_i,
	
	output reg [7:0] executed_id_o,
	output reg [31:0] rename_write_data_o,
	output reg [7:0] rename_write_idx_o
);
	//assign rename_write_data_o = alu_result;
	
	always @(posedge clk_i) begin
		if(rst_i) begin
		      executed_id_o <= 0;
		      rename_write_idx_o <= 0;
		      rename_write_data_o <= 0;
	    end
		          
		else  begin
		      rename_write_data_o <= alu_result;
		      executed_id_o <= exec_id_i;
		      rename_write_idx_o <= exec_id_i;
		end
	end
endmodule
		
