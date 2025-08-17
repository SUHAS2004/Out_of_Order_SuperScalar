module fetch(
	input wire clk_i,
	input wire rst_i,
	input wire stall_i,
	input wire [31:0] instr1_i,
	input wire [31:0] instr2_i,
	input wire [31:0] instr3_i,
	input wire [31:0] instr4_i,
	output wire [12:0] dispatch_instr1,
	output wire [12:0] dispatch_instr2,
	output wire [12:0] dispatch_instr3,
	output wire [12:0] dispatch_instr4,
	output reg [56:0] instr1_o,
	output reg [56:0] instr2_o,
	output reg [56:0] instr3_o,
	output reg [56:0] instr4_o
	);
	reg [7:0] operand_decider [31:0];
	reg [7:0] id_generator;
	
	assign dispatch_instr1 = {instr1_o[55:48],instr1_o[27:23]};
	assign dispatch_instr2 = {instr2_o[55:48],instr2_o[27:23]};
	assign dispatch_instr3 = {instr3_o[55:48],instr3_o[27:23]};
	assign dispatch_instr4 = {instr4_o[55:48],instr4_o[27:23]};
    	integer i;
	always @(posedge clk_i or posedge rst_i) begin
		if(rst_i) begin 
			instr1_o <= 55'b0;
			instr2_o <= 55'b0;
			instr3_o <= 55'b0;
			instr4_o <= 55'b0;
			id_generator <= 8'b00000001;
			for(i=0;i<32;i=i+1) operand_decider[i] <= 0;
		end
		else begin
		    
			instr1_o[47:16] <= instr1_i;
			instr2_o[47:16] <= instr2_i;
			instr3_o[47:16] <= instr3_i;
			instr4_o[47:16] <= instr4_i;
			
			instr1_o[55:48] <= id_generator;
			instr2_o[55:48] <= id_generator + 1;
			instr3_o[55:48] <= id_generator + 2;
			instr4_o[55:48] <= id_generator + 3;
			
			instr1_o[56] <= 1;
			instr2_o[56] <= 1;
			instr3_o[56] <= 1;
			instr4_o[56] <= 1;
		
			instr1_o[7:0] <= operand_decider[instr1_i[19:15]];   
			instr1_o[15:8] <= operand_decider[instr1_i[24:20]]; 
			instr2_o[7:0] <= operand_decider[instr2_i[19:15]];   
			instr2_o[15:8] <= operand_decider[instr2_i[24:20]]; 
			instr3_o[7:0] <= operand_decider[instr3_i[19:15]];   
			instr3_o[15:8] <= operand_decider[instr3_i[24:20]]; 
			instr4_o[7:0] <= operand_decider[instr4_i[19:15]];   
			instr4_o[15:8] <= operand_decider[instr4_i[24:20]]; 
		    
		    
			if(instr1_i[11:7] == instr2_i[19:15] && instr1_i[11:7] != 5'b0) instr2_o[7:0] <= id_generator;
			if(instr1_i[11:7] == instr2_i[24:20] && instr1_i[11:7] != 5'b0) instr2_o[15:8] <= id_generator;
			if(instr1_i[11:7] == instr3_i[19:15] && instr1_i[11:7] != 5'b0) instr3_o[7:0] <= id_generator;
			if(instr1_i[11:7] == instr3_i[24:20] && instr1_i[11:7] != 5'b0) instr3_o[15:8] <= id_generator;
			if(instr1_i[11:7] == instr4_i[19:15] && instr1_i[11:7] != 5'b0) instr4_o[7:0] <= id_generator;
			if(instr1_i[11:7] == instr4_i[24:20] && instr1_i[11:7] != 5'b0) instr4_o[15:8] <= id_generator;
			
			if(instr2_i[11:7] == instr3_i[19:15] && instr2_i[11:7] != 5'b0) instr3_o[7:0] <= id_generator + 1;
			if(instr2_i[11:7] == instr3_i[24:20] && instr2_i[11:7] != 5'b0) instr3_o[15:8] <= id_generator + 1;
			if(instr2_i[11:7] == instr4_i[19:15] && instr2_i[11:7] != 5'b0) instr4_o[7:0] <= id_generator + 1;
			if(instr2_i[11:7] == instr4_i[24:20] && instr2_i[11:7] != 5'b0) instr4_o[15:8] <= id_generator + 1;
			
			if(instr3_i[11:7] == instr4_i[19:15] && instr3_i[11:7] != 5'b0) instr4_o[7:0] <= id_generator + 2;
			if(instr3_i[11:7] == instr4_i[24:20] && instr3_i[11:7] != 5'b0) instr4_o[15:8] <= id_generator + 2;
			
			operand_decider[instr1_i[11:7]] <= id_generator;
			operand_decider[instr2_i[11:7]] <= id_generator + 1; 
			operand_decider[instr3_i[11:7]] <= id_generator + 2; 
			operand_decider[instr4_i[11:7]] <= id_generator + 3;
			operand_decider[5'b00000] <= 5'b00000 ; // the r0 is not used by anyone
			
			id_generator <= id_generator + 4; 

		end
	end
endmodule			
		
