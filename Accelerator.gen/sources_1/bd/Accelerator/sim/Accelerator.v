//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Wed Dec  9 17:32:54 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target Accelerator.bd
//Design      : Accelerator
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Accelerator,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Accelerator,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=3,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Accelerator.hwdef" *) 
module Accelerator
   (AR_B_0_0,
    AW_A_0_0,
    CR_B_0,
    CW_A_0,
    Data_in_0_0,
    clk_0_0,
    data_out_0,
    data_out_1,
    data_out_2,
    data_out_valid_0,
    data_valid_out_0,
    relu_ready_0,
    row_ready_0,
    rst_0_0);
  input AR_B_0_0;
  input AW_A_0_0;
  output CR_B_0;
  output CW_A_0;
  input [1023:0]Data_in_0_0;
  input clk_0_0;
  output [4223:0]data_out_0;
  output [1023:0]data_out_1;
  output [1023:0]data_out_2;
  output data_out_valid_0;
  output data_valid_out_0;
  output relu_ready_0;
  output row_ready_0;
  input rst_0_0;

  wire AR_B_0_0;
  wire AW_A_0_0;
  wire CR_B_0;
  wire CW_A_0;
  wire [1023:0]Data_in_0_0;
  wire clk_0_0;
  wire [4223:0]data_out_0;
  wire [1023:0]data_out_1;
  wire [1023:0]data_out_2;
  wire data_out_valid_0;
  wire data_valid_out_0;
  wire relu_ready_0;
  wire row_ready_0;
  wire rst_0_0;

  Accelerator_MUX_Convolution_0_0 MUX_Convolution_0
       (.AR_B_0(AR_B_0_0),
        .AW_A_0(AW_A_0_0),
        .Bias_0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .Bus_valid_Size_0({1'b0,1'b0,1'b0}),
        .CR_B(CR_B_0),
        .CW_A(CW_A_0),
        .Data_in_0(Data_in_0_0),
        .Padding_0({1'b0,1'b0}),
        .Stride_0({1'b0,1'b0}),
        .clk_0(clk_0_0),
        .data_out(data_out_0),
        .kernel_0({1'b0,1'b0}),
        .mux_sel({1'b0,1'b0,1'b0,1'b0}),
        .rst_0(rst_0_0),
        .selector_0(1'b0));
  Accelerator_MUX_Maxpool_0_0 MUX_Maxpool_0
       (.clk_0(clk_0_0),
        .config_in_0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .data_out(data_out_1),
        .data_out_valid(data_out_valid_0),
        .mux_sel({1'b0,1'b0,1'b0}),
        .ready_transmit_0(AR_B_0_0),
        .reset_0(rst_0_0),
        .row_in_0(Data_in_0_0),
        .row_ready(row_ready_0),
        .row_valid_0(AW_A_0_0));
  Accelerator_MUX_ReLU_0_0 MUX_ReLU_0
       (.M_ready_0(AR_B_0_0),
        .clk_0(clk_0_0),
        .data_in_0(Data_in_0_0),
        .data_out(data_out_2),
        .data_valid_0(AW_A_0_0),
        .data_valid_out(data_valid_out_0),
        .mux_sel({1'b0,1'b0,1'b0,1'b0}),
        .relu_ready(relu_ready_0),
        .reset_0(rst_0_0));
endmodule
