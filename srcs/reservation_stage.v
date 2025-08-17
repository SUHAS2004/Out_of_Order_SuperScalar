module rs(
	input wire clk_i,
	input wire rst_i,
	input wire stall_i,
	input wire [56:0] instr1_i,
	input wire [56:0] instr2_i,
	input wire [56:0] instr3_i,
	input wire [56:0] instr4_i,
	input wire [7:0] executed_id1,
	input wire [7:0] executed_id2,
	input wire [7:0] executed_id3,
	input wire [7:0] executed_id4,
	output wire [56:0] instr1_o,
	output wire [56:0] instr2_o,
	output wire [56:0] instr3_o,
	output wire [56:0] instr4_o
	);
	reg [56:0] res_stage [255:0]; // valid1+id8+opcode32+opa8+opb8
	reg exec_table [255:0];
	reg ready_table [255:0];
	reg [1:0] fetch_counter;
	reg [56:0] instr_o[3:0];
	
	
	assign instr1_o = instr_o[0];
	assign instr2_o = instr_o[1];
	assign instr3_o = instr_o[2];
	assign instr4_o = instr_o[3];
	integer i;
	always @(posedge clk_i) begin
		if(rst_i) begin
		  for(i=0;i<256;i=i+1) begin
			exec_table[i] <= 0;
			res_stage[i] <= 0;
            ready_table[i] <= 0;
          end 
          instr_o[2] <= 0;
          for(i=0;i<4;i=i+1) begin
             instr_o[i] <= 0;
          end
          fetch_counter <= 0;
		end
		else begin
			//update exec_table
			exec_table[executed_id1] <= 1;
			exec_table[executed_id2] <= 1;
			exec_table[executed_id3] <= 1;
			exec_table[executed_id4] <= 1;
			
			//update ready_table
			for(i=0;i<256;i=i+1) begin
			    if(res_stage[i][56] == 1) begin
				    if(exec_table[res_stage[i][15:8]] == 1 && exec_table[res_stage[i][7:0]] == 1) ready_table[i] <= 1;
				end
			end
			
			//fetch 4 instructions for execution
			for(i=0;i<4;i=i+1) begin
				instr_o[i] <= 0;
			end
			for(i=255;i>-1;i=i-1) begin
				if(ready_table[res_stage[i][55:48]] == 1 && res_stage[i][56] == 1) begin 
				    if(instr1_o != res_stage[i] && instr2_o != res_stage[i] && instr3_o != res_stage[i] && instr4_o != res_stage[i]) begin //Im quite skeptic if this line will work
                        instr_o[fetch_counter] <= res_stage[i];
                        fetch_counter = fetch_counter + 1;
                    end
				end
			end
			
			//update the valid bit of the rs to 0 for fetched instruction to avoid re-fetching
			res_stage[instr1_o[55:48]][56] <= 0;
			res_stage[instr2_o[55:48]][56] <= 0;
			res_stage[instr3_o[55:48]][56] <= 0;
			res_stage[instr4_o[55:48]][56] <= 0;
			
			//add the newly fetched instructions
			res_stage[instr1_i[55:48]] <= instr1_i;
			res_stage[instr2_i[55:48]] <= instr2_i;
			res_stage[instr3_i[55:48]] <= instr3_i;
			res_stage[instr4_i[55:48]] <= instr4_i;
			

			
		end
	end
endmodule
						
						
						
						
			
						
						
						
						
						
						
			
			
			
			
			
			
