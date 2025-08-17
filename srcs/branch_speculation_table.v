 module branch_speculation_table(
	input wire clk_i,
	input wire rst_i,
	input wire stall_i,
	
	input wire [7:0] fetch_id1,
	input wire fetch_speculation1,
	input wire [7:0] fetch_id2,
	input wire fetch_speculation2,
	
	input wire [7:0] exec_id,
	input wire exec_branch_taken,
	output reg flush,
	output reg [7:0] instr_id
	);
	
	reg [1:0] bht [255:0];
	
	always @(posedge clk_i) begin
		if(rst_i) begin
			flush <= 0;
		instr_id <= 0;
		end
		else begin
			instr_id <= exec_id;
		
			// Add the fetched branch instruction id with the speculation in the bht		
			bht[fetch_id1] <= {1,fetch_speculation1};
			bht[fetch_id2] <= {1,fetch_speculation2};
			
			// Check if the speculation is right
			if(bht[exec_id][1]) begin
				 flush <= bht[exec_id] ^ exec_branch_taken; 
			end
		end
	end
