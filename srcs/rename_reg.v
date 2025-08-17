module rename_reg(
	input wire clk_i,
	input wire rst_i,
	input wire stall_i,
	
////////////////   exec inputs //////////////////

	input wire [4:0] i1_idx1_r,
	input wire [4:0] i1_idx2_r,
	input wire [4:0] i2_idx1_r,
	input wire [4:0] i2_idx2_r,
	input wire [4:0] i3_idx1_r,
	input wire [4:0] i3_idx2_r,
	input wire [4:0] i4_idx1_r,
	input wire [4:0] i4_idx2_r,
	input wire [4:0] i1_idx_w,
	input wire [4:0] i2_idx_w,
	input wire [4:0] i3_idx_w,
	input wire [4:0] i4_idx_w,
	input wire [37:0] i1_data_w,
	input wire [37:0] i2_data_w,
	input wire [37:0] i3_data_w,
	input wire [37:0] i4_data_w,
	
///////////////   ID inputs /////////////////////

	input wire [4:0] id_read_addr,
	input wire [4:0] id_write_addr,
	input wire [37:0] id_write_data,
	
/////////////     exec outputs //////////////////
		
	output reg [37:0] i1_idx1_ro,
	output reg [37:0] i1_idx2_ro,
	output reg [37:0] i2_idx1_ro,
	output reg [37:0] i2_idx2_ro,
	output reg [37:0] i3_idx1_ro,
	output reg [37:0] i3_idx2_ro,
	output reg [37:0] i4_idx1_ro,
	output reg [37:0] i4_idx2_ro);
	
////////////      ID outputs /////////////////

	output reg [37:0] id_data;

	
	reg [37:0] reg_file [31:0];
	integer i;
	always @(posedge clk_i) begin
		if(rst_i) begin
			i1_idx1_ro <= 0;
			i1_idx2_ro <= 0;
			i2_idx1_ro <= 0;
			i2_idx2_ro <= 0;
			i3_idx1_ro <= 0;
			i3_idx2_ro <= 0;
			i4_idx1_ro <= 0;
			i4_idx2_ro <= 0;
			for(i=0;i<32;i=i+1) begin
			     reg_file[i] <= 2;
			end
		end
		else begin
			i1_idx1_ro <= reg_file[i1_idx1_r];
			i1_idx2_ro <= reg_file[i1_idx2_r];
			i2_idx1_ro <= reg_file[i2_idx1_r];
			i2_idx2_ro <= reg_file[i2_idx2_r];
			i3_idx1_ro <= reg_file[i3_idx1_r];
			i3_idx2_ro <= reg_file[i3_idx2_r];
			i4_idx1_ro <= reg_file[i4_idx1_r];
			i4_idx2_ro <= reg_file[i4_idx2_r];
			
			reg_file[i1_idx_w] <= i1_data_w;
			reg_file[i2_idx_w] <= i2_data_w;
			reg_file[i3_idx_w] <= i3_data_w;
			reg_file[i4_idx_w] <= i4_data_w;
			
		end
	end
endmodule
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
			
