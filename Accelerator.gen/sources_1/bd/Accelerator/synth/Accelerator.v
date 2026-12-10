//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Thu Dec 10 15:15:58 2026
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
    config_in_0_0,
    data_out_0,
    data_out_1,
    data_out_2,
    data_out_valid_0,
    data_valid_out_0,
    mux_sel_0,
    mux_sel_1,
    mux_sel_2,
    relu_ready_0,
    reset_0,
    row_ready_0,
    selector_0_0,
    target_pixels_0);
  input AR_B_0_0;
  input AW_A_0_0;
  output CR_B_0;
  output CW_A_0;
  input [1023:0]Data_in_0_0;
  input clk_0_0;
  input [15:0]config_in_0_0;
  output [4223:0]data_out_0;
  output [1023:0]data_out_1;
  output [1023:0]data_out_2;
  output data_out_valid_0;
  output data_valid_out_0;
  input [3:0]mux_sel_0;
  input [2:0]mux_sel_1;
  input [3:0]mux_sel_2;
  output relu_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_0;
  output row_ready_0;
  input selector_0_0;
  output [9:0]target_pixels_0;

  wire AR_B_0_0;
  wire AW_A_0_0;
  wire CR_B_0;
  wire CW_A_0;
  wire [1023:0]Data_in_0_0;
  wire clk_0_0;
  wire [15:0]config_in_0_0;
  wire [4223:0]data_out_0;
  wire [1023:0]data_out_1;
  wire [1023:0]data_out_2;
  wire data_out_valid_0;
  wire data_valid_out_0;
  wire [3:0]mux_sel_0;
  wire [2:0]mux_sel_1;
  wire [3:0]mux_sel_2;
  wire relu_ready_0;
  wire reset_0;
  wire row_ready_0;
  wire selector_0_0;
  wire [9:0]target_pixels_0;

  Accelerator_MUX_Convolution_0_0 MUX_Convolution_0
       (.AR_B_0(AR_B_0_0),
        .AW_A_0(AW_A_0_0),
        .CR_B(CR_B_0),
        .CW_A(CW_A_0),
        .Data_in_0(Data_in_0_0),
        .clk_0(clk_0_0),
        .data_out(data_out_0),
        .mux_sel(mux_sel_0),
        .reset(reset_0),
        .selector_0(selector_0_0));
  Accelerator_MUX_Maxpool_0_0 MUX_Maxpool_0
       (.clk_0(clk_0_0),
        .config_in_0(config_in_0_0),
        .data_out(data_out_2),
        .data_out_valid(data_out_valid_0),
        .mux_sel(mux_sel_1),
        .ready_transmit_0(AR_B_0_0),
        .reset_0(reset_0),
        .row_in_0(Data_in_0_0),
        .row_ready(row_ready_0),
        .row_valid_0(AW_A_0_0),
        .target_pixels(target_pixels_0));
  Accelerator_MUX_ReLU_0_0 MUX_ReLU_0
       (.M_ready_0(AR_B_0_0),
        .clk_0(clk_0_0),
        .data_in_0(Data_in_0_0),
        .data_out(data_out_1),
        .data_valid_0(AW_A_0_0),
        .data_valid_out(data_valid_out_0),
        .mux_sel(mux_sel_2),
        .relu_ready(relu_ready_0),
        .reset_0(reset_0));
endmodule
