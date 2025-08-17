module rob(
	input clk_i,
	input rst_i,
	input stall,
	input [7:0] executed_id1, //comes from exex stage
	input [7:0] executed_id2,
	input [7:0] executed_id3,
	input [7:0] executed_id4,
	input [31:0] wb_data1,
	input [31:0] wb_data2,
	input [31:0] wb_data3,
	input [31:0] wb_data4,
	
	input [12:0] arch_destination1, //dispatch architecture register index for id
	input [12:0] arch_destination2,
	input [12:0] arch_destination3,
	input [12:0] arch_destination4,
	
	output reg [4:0] wb_arch_idx1, // goes to arch reg
	output reg [4:0] wb_arch_idx2,
	output reg [4:0] wb_arch_idx3,
	output reg [4:0] wb_arch_idx4,
	output reg [31:0] wb_arch_data1,
	output reg [31:0] wb_arch_data2,
	output reg [31:0] wb_arch_data3,
	output reg [31:0] wb_arch_data4
	);
	
	reg [37:0] rob_stage [255:0];
	integer i;
	reg [7:0] retire_counter;
	wire [7:0] retire_counter_plus1;
	wire [7:0] retire_counter_plus2;
	wire [7:0] retire_counter_plus3;
	
	assign retire_counter_plus1 = retire_counter + 1;
	assign retire_counter_plus2 = retire_counter + 2;
	assign retire_counter_plus3 = retire_counter + 3;
	
	always @(posedge clk_i) begin
		if(rst_i) begin
			for(i=0;i<256;i=i+1) begin
				rob_stage[i] <= 0;
			end
			wb_arch_idx1 <= 0;
			wb_arch_idx2 <= 0;
			wb_arch_idx3 <= 0;
			wb_arch_idx4 <= 0;
			wb_arch_data1 <= 0;
			wb_arch_data2 <= 0;
			wb_arch_data3 <= 0;
			wb_arch_data4 <= 0;
			retire_counter <= 8'b00000001;
		end
		else begin
			// update the dispatched ids
			rob_stage[arch_destination1[12:5]][36:32] <= arch_destination1[4:0];
			rob_stage[arch_destination2[12:5]][36:32] <= arch_destination2[4:0];
			rob_stage[arch_destination3[12:5]][36:32] <= arch_destination3[4:0];
			rob_stage[arch_destination4[12:5]][36:32] <= arch_destination4[4:0];
			
			//update the executed bit and data
			rob_stage[executed_id1][31:0] <= wb_data1;
			rob_stage[executed_id2][31:0] <= wb_data2;
			rob_stage[executed_id3][31:0] <= wb_data3;
			rob_stage[executed_id4][31:0] <= wb_data4;
			rob_stage[executed_id1][37] <= 1;
			rob_stage[executed_id2][37] <= 1;
			rob_stage[executed_id3][37] <= 1;
			rob_stage[executed_id4][37] <= 1;
			
			//retiring from rob
			if(retire_counter < 251) begin
				if(rob_stage[retire_counter][37]) begin
					wb_arch_idx1 <= rob_stage[retire_counter][36:32];
					wb_arch_data1 <= rob_stage[retire_counter][31:0];
					retire_counter <= retire_counter_plus1;
					if(rob_stage[retire_counter_plus1][37]) begin
						wb_arch_idx2 <= rob_stage[retire_counter_plus1][36:32];	
						wb_arch_data2 <= rob_stage[retire_counter_plus1][31:0];
						retire_counter <= retire_counter_plus2;
						if(rob_stage[retire_counter_plus2][37]) begin
							wb_arch_idx3 <= rob_stage[retire_counter_plus2][36:32];	
							wb_arch_data3 <= rob_stage[retire_counter_plus2][31:0];
							retire_counter <= retire_counter_plus3;
							if(rob_stage[retire_counter_plus3][37]) begin
								wb_arch_idx4 <= rob_stage[retire_counter_plus3][36:32];
								wb_arch_data4 <= rob_stage[retire_counter_plus3][31:0];
								retire_counter <= retire_counter + 4;
							end
						end
					end
				end
			end
		end
	end
endmodule	
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
