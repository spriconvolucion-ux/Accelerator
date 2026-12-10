//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Thu Dec 10 17:19:58 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target Accelerator.bd
//Design      : Accelerator
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Accelerator,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Accelerator,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=6,numReposBlks=6,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=6,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Accelerator.hwdef" *) 
module Accelerator
   (AR_B_0,
    AW_A_0,
    Bias_0,
    Bus_valid_Size_0,
    CR_B_0,
    CR_B_1,
    CW_A_0,
    CW_A_1,
    Data_in_0,
    M_ready_0,
    Padding_0,
    Stride_0,
    clk_0,
    clk_1,
    clk_2,
    config_in_0,
    data_in_1,
    data_out_0,
    data_out_1,
    data_out_2,
    data_out_3,
    data_out_4,
    data_out_5,
    data_out_valid_0,
    data_out_valid_1,
    data_valid_0,
    data_valid_out_0,
    data_valid_out_1,
    kernel_0,
    ready_transmit_0,
    relu_ready_0,
    relu_ready_1,
    reset_0,
    reset_1,
    row_in_0,
    row_ready_0,
    row_ready_1,
    row_valid_0,
    rst_0,
    selector_0,
    target_pixels_0,
    target_pixels_1);
  input AR_B_0;
  input AW_A_0;
  input [7:0]Bias_0;
  input [2:0]Bus_valid_Size_0;
  output CR_B_0;
  output CR_B_1;
  output CW_A_0;
  output CW_A_1;
  input [1023:0]Data_in_0;
  input M_ready_0;
  input [1:0]Padding_0;
  input [1:0]Stride_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET rst_0, CLK_DOMAIN Accelerator_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_1 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_1, ASSOCIATED_RESET reset_0, CLK_DOMAIN Accelerator_clk_1, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_2 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_2, ASSOCIATED_RESET reset_1, CLK_DOMAIN Accelerator_clk_2, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_2;
  input [15:0]config_in_0;
  input [1023:0]data_in_1;
  output [4223:0]data_out_0;
  output [4223:0]data_out_1;
  output [1023:0]data_out_2;
  output [1023:0]data_out_3;
  output [1023:0]data_out_4;
  output [1023:0]data_out_5;
  output data_out_valid_0;
  output data_out_valid_1;
  input data_valid_0;
  output data_valid_out_0;
  output data_valid_out_1;
  input [1:0]kernel_0;
  input ready_transmit_0;
  output relu_ready_0;
  output relu_ready_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_1 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_1, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_1;
  input [1023:0]row_in_0;
  output row_ready_0;
  output row_ready_1;
  input row_valid_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input rst_0;
  input selector_0;
  output [9:0]target_pixels_0;
  output [9:0]target_pixels_1;

  wire AR_B_0;
  wire AW_A_0;
  wire [7:0]Bias_0;
  wire [2:0]Bus_valid_Size_0;
  wire CR_B_0;
  wire CR_B_1;
  wire CW_A_0;
  wire CW_A_1;
  wire [1023:0]Data_in_0;
  wire M_ready_0;
  wire [1:0]Padding_0;
  wire [1:0]Stride_0;
  wire clk_0;
  wire clk_1;
  wire clk_2;
  wire [15:0]config_in_0;
  wire [1023:0]data_in_1;
  wire [4223:0]data_out_0;
  wire [4223:0]data_out_1;
  wire [1023:0]data_out_2;
  wire [1023:0]data_out_3;
  wire [1023:0]data_out_4;
  wire [1023:0]data_out_5;
  wire data_out_valid_0;
  wire data_out_valid_1;
  wire data_valid_0;
  wire data_valid_out_0;
  wire data_valid_out_1;
  wire [1:0]kernel_0;
  wire ready_transmit_0;
  wire relu_ready_0;
  wire relu_ready_1;
  wire reset_0;
  wire reset_1;
  wire [1023:0]row_in_0;
  wire row_ready_0;
  wire row_ready_1;
  wire row_valid_0;
  wire rst_0;
  wire selector_0;
  wire [9:0]target_pixels_0;
  wire [9:0]target_pixels_1;

  Accelerator_Convolution_0_0 Convolution_0
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(Bias_0),
        .Bus_valid_Size(Bus_valid_Size_0),
        .CR_B(CR_B_0),
        .CW_A(CW_A_0),
        .Data_in(Data_in_0),
        .Padding(Padding_0),
        .Stride(Stride_0),
        .clk(clk_0),
        .data_out(data_out_0),
        .kernel(kernel_0),
        .rst(rst_0),
        .selector(selector_0));
  Accelerator_Convolution_0_1 Convolution_1
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(Bias_0),
        .Bus_valid_Size(Bus_valid_Size_0),
        .CR_B(CR_B_1),
        .CW_A(CW_A_1),
        .Data_in(Data_in_0),
        .Padding(Padding_0),
        .Stride(Stride_0),
        .clk(clk_0),
        .data_out(data_out_1),
        .kernel(kernel_0),
        .rst(rst_0),
        .selector(selector_0));
  Accelerator_Maxpool_top_0_0 Maxpool_top_0
       (.clk(clk_1),
        .config_in(config_in_0),
        .data_out(data_out_2),
        .data_out_valid(data_out_valid_0),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_0),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_0));
  Accelerator_Maxpool_top_0_1 Maxpool_top_1
       (.clk(clk_1),
        .config_in(config_in_0),
        .data_out(data_out_3),
        .data_out_valid(data_out_valid_1),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_1),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_1));
  Accelerator_ReLU_8B_0_0 ReLU_8B_0
       (.M_ready(M_ready_0),
        .clk(clk_2),
        .data_in(data_in_1),
        .data_out(data_out_4),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_0),
        .relu_ready(relu_ready_0),
        .reset(reset_1));
  Accelerator_ReLU_8B_0_1 ReLU_8B_1
       (.M_ready(M_ready_0),
        .clk(clk_2),
        .data_in(data_in_1),
        .data_out(data_out_5),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_1),
        .relu_ready(relu_ready_1),
        .reset(reset_1));
endmodule
