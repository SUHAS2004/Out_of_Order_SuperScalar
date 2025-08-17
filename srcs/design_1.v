//Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
//Date        : Mon Feb 17 15:32:08 2025
//Host        : suhasg-HP-Pavilion-Laptop-15-eg1xxx running 64-bit Ubuntu 24.04.1 LTS
//Command     : generate_target design_1.bd
//Design      : design_1
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=3,numPkgbdBlks=0,bdsource=USER,da_board_cnt=7,da_clkrst_cnt=4,synth_mode=OOC_per_IP}" *) (* HW_HANDOFF = "design_1.hwdef" *) 
module design_1
   (clk_100MHz,
    reset_rtl_0);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_100MHZ CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_100MHZ, CLK_DOMAIN design_1_clk_100MHz, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000" *) input clk_100MHz;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_RTL_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_RTL_0, INSERT_VIP 0, POLARITY ACTIVE_HIGH" *) input reset_rtl_0;

  wire [57:0]Net2;
  wire [31:0]Net3;
  wire [31:0]Net4;
  wire [31:0]Net5;
  wire [31:0]Net6;
  wire clk_100MHz_1;
  wire clk_wiz_0_clk_out1;
  wire [5:0]encoderr_0_out;
  wire encoderr_0_valid;
  wire [3:0]program_file_0_opcode_ra_idx_i;
  wire [3:0]program_file_0_opcode_rb_idx_i;
  wire [3:0]program_file_0_opcode_rd_idx_i;
  wire program_file_0_opcode_valid_i;
  wire reset_rtl_0_1;
  wire [31:0]riscv_exec_0_branch_pc_o;
  wire riscv_exec_0_branch_request_o;
  wire riscv_exec_0_stall_o;
  wire [3:0]riscv_exec_0_writeback_idx_o;
  wire riscv_exec_0_writeback_squash_o;
  wire [31:0]riscv_exec_0_writeback_value_o;
  wire [0:0]rst_1;

  assign clk_100MHz_1 = clk_100MHz;
  assign reset_rtl_0_1 = reset_rtl_0;
  design_1_clk_wiz_0_2 clk_wiz_0
       (.clk_in1(clk_100MHz_1),
        .clk_out1(clk_wiz_0_clk_out1),
        .reset(reset_rtl_0_1));
  design_1_encoderr_0_0 encoderr_0
       (.inn(Net2),
        .outt(encoderr_0_out),
        .valid(encoderr_0_valid));
  design_1_ila_0_1 ila_0
       (.clk(clk_wiz_0_clk_out1),
        .probe0(rst_1),
        .probe1(rst_1),
        .probe10(program_file_0_opcode_rb_idx_i),
        .probe11(riscv_exec_0_branch_pc_o),
        .probe12(riscv_exec_0_writeback_idx_o),
        .probe13(riscv_exec_0_branch_request_o),
        .probe14(riscv_exec_0_writeback_squash_o),
        .probe15(riscv_exec_0_stall_o),
        .probe16(riscv_exec_0_writeback_value_o),
        .probe17(encoderr_0_out),
        .probe18(encoderr_0_valid),
        .probe2(Net2),
        .probe3(program_file_0_opcode_valid_i),
        .probe4(Net6),
        .probe5(Net5),
        .probe6(Net3),
        .probe7(Net4),
        .probe8(program_file_0_opcode_rd_idx_i),
        .probe9(program_file_0_opcode_ra_idx_i));
  design_1_program_file_0_0 program_file_0
       (.clk_i(clk_wiz_0_clk_out1),
        .opcode_instr_i(Net2),
        .opcode_opcode_i(Net6),
        .opcode_pc_i(Net5),
        .opcode_ra_idx_i(program_file_0_opcode_ra_idx_i),
        .opcode_ra_operand_i(Net3),
        .opcode_rb_idx_i(program_file_0_opcode_rb_idx_i),
        .opcode_rb_operand_i(Net4),
        .opcode_rd_idx_i(program_file_0_opcode_rd_idx_i),
        .opcode_valid_i(program_file_0_opcode_valid_i),
        .rst_i(rst_1));
  design_1_riscv_exec_0_0 riscv_exec_0
       (.branch_pc_o(riscv_exec_0_branch_pc_o),
        .branch_request_o(riscv_exec_0_branch_request_o),
        .clk_i(clk_wiz_0_clk_out1),
        .opcode_instr_i(Net2),
        .opcode_opcode_i(Net6),
        .opcode_pc_i(Net5),
        .opcode_ra_idx_i(program_file_0_opcode_ra_idx_i),
        .opcode_ra_operand_i(Net3),
        .opcode_rb_idx_i(program_file_0_opcode_rb_idx_i),
        .opcode_rb_operand_i(Net4),
        .opcode_rd_idx_i(program_file_0_opcode_rd_idx_i),
        .opcode_valid_i(program_file_0_opcode_valid_i),
        .rst_i(rst_1),
        .stall_o(riscv_exec_0_stall_o),
        .writeback_idx_o(riscv_exec_0_writeback_idx_o),
        .writeback_squash_o(riscv_exec_0_writeback_squash_o),
        .writeback_value_o(riscv_exec_0_writeback_value_o));
  design_1_vio_0_0 vio_0
       (.clk(clk_wiz_0_clk_out1),
        .probe_in0(riscv_exec_0_branch_pc_o),
        .probe_out0(rst_1));
endmodule
