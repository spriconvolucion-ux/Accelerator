//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Wed Dec  9 17:17:35 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target ReLU.bd
//Design      : ReLU
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "ReLU,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=ReLU,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=12,numReposBlks=12,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "ReLU.hwdef" *) 
module ReLU
   (M_ready_0,
    clk_0,
    data_in_0,
    data_out_0,
    data_out_1,
    data_out_10,
    data_out_11,
    data_out_2,
    data_out_3,
    data_out_4,
    data_out_5,
    data_out_6,
    data_out_7,
    data_out_8,
    data_out_9,
    data_valid_0,
    data_valid_out_0,
    data_valid_out_1,
    data_valid_out_10,
    data_valid_out_11,
    data_valid_out_2,
    data_valid_out_3,
    data_valid_out_4,
    data_valid_out_5,
    data_valid_out_6,
    data_valid_out_7,
    data_valid_out_8,
    data_valid_out_9,
    relu_ready_0,
    relu_ready_1,
    relu_ready_10,
    relu_ready_11,
    relu_ready_2,
    relu_ready_3,
    relu_ready_4,
    relu_ready_5,
    relu_ready_6,
    relu_ready_7,
    relu_ready_8,
    relu_ready_9,
    reset_0);
  input M_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET reset_0, CLK_DOMAIN ReLU_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  input [1023:0]data_in_0;
  output [1023:0]data_out_0;
  output [1023:0]data_out_1;
  output [1023:0]data_out_10;
  output [1023:0]data_out_11;
  output [1023:0]data_out_2;
  output [1023:0]data_out_3;
  output [1023:0]data_out_4;
  output [1023:0]data_out_5;
  output [1023:0]data_out_6;
  output [1023:0]data_out_7;
  output [1023:0]data_out_8;
  output [1023:0]data_out_9;
  input data_valid_0;
  output data_valid_out_0;
  output data_valid_out_1;
  output data_valid_out_10;
  output data_valid_out_11;
  output data_valid_out_2;
  output data_valid_out_3;
  output data_valid_out_4;
  output data_valid_out_5;
  output data_valid_out_6;
  output data_valid_out_7;
  output data_valid_out_8;
  output data_valid_out_9;
  output relu_ready_0;
  output relu_ready_1;
  output relu_ready_10;
  output relu_ready_11;
  output relu_ready_2;
  output relu_ready_3;
  output relu_ready_4;
  output relu_ready_5;
  output relu_ready_6;
  output relu_ready_7;
  output relu_ready_8;
  output relu_ready_9;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_0;

  wire M_ready_0;
  wire clk_0;
  wire [1023:0]data_in_0;
  wire [1023:0]data_out_0;
  wire [1023:0]data_out_1;
  wire [1023:0]data_out_10;
  wire [1023:0]data_out_11;
  wire [1023:0]data_out_2;
  wire [1023:0]data_out_3;
  wire [1023:0]data_out_4;
  wire [1023:0]data_out_5;
  wire [1023:0]data_out_6;
  wire [1023:0]data_out_7;
  wire [1023:0]data_out_8;
  wire [1023:0]data_out_9;
  wire data_valid_0;
  wire data_valid_out_0;
  wire data_valid_out_1;
  wire data_valid_out_10;
  wire data_valid_out_11;
  wire data_valid_out_2;
  wire data_valid_out_3;
  wire data_valid_out_4;
  wire data_valid_out_5;
  wire data_valid_out_6;
  wire data_valid_out_7;
  wire data_valid_out_8;
  wire data_valid_out_9;
  wire relu_ready_0;
  wire relu_ready_1;
  wire relu_ready_10;
  wire relu_ready_11;
  wire relu_ready_2;
  wire relu_ready_3;
  wire relu_ready_4;
  wire relu_ready_5;
  wire relu_ready_6;
  wire relu_ready_7;
  wire relu_ready_8;
  wire relu_ready_9;
  wire reset_0;

  ReLU_ReLU_8B_0_0 ReLU_8B_0
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_0),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_0),
        .relu_ready(relu_ready_0),
        .reset(reset_0));
  ReLU_ReLU_8B_0_1 ReLU_8B_1
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_5),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_5),
        .relu_ready(relu_ready_5),
        .reset(reset_0));
  ReLU_ReLU_8B_2_1 ReLU_8B_10
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_3),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_3),
        .relu_ready(relu_ready_3),
        .reset(reset_0));
  ReLU_ReLU_8B_3_1 ReLU_8B_11
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_4),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_4),
        .relu_ready(relu_ready_4),
        .reset(reset_0));
  ReLU_ReLU_8B_0_2 ReLU_8B_2
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_6),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_6),
        .relu_ready(relu_ready_6),
        .reset(reset_0));
  ReLU_ReLU_8B_1_0 ReLU_8B_3
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_7),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_7),
        .relu_ready(relu_ready_7),
        .reset(reset_0));
  ReLU_ReLU_8B_0_3 ReLU_8B_4
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_8),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_8),
        .relu_ready(relu_ready_8),
        .reset(reset_0));
  ReLU_ReLU_8B_1_1 ReLU_8B_5
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_9),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_9),
        .relu_ready(relu_ready_9),
        .reset(reset_0));
  ReLU_ReLU_8B_2_0 ReLU_8B_6
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_10),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_10),
        .relu_ready(relu_ready_10),
        .reset(reset_0));
  ReLU_ReLU_8B_3_0 ReLU_8B_7
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_1),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_1),
        .relu_ready(relu_ready_1),
        .reset(reset_0));
  ReLU_ReLU_8B_0_4 ReLU_8B_8
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_2),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_2),
        .relu_ready(relu_ready_2),
        .reset(reset_0));
  ReLU_ReLU_8B_1_2 ReLU_8B_9
       (.M_ready(M_ready_0),
        .clk(clk_0),
        .data_in(data_in_0),
        .data_out(data_out_11),
        .data_valid(data_valid_0),
        .data_valid_out(data_valid_out_11),
        .relu_ready(relu_ready_11),
        .reset(reset_0));
endmodule
