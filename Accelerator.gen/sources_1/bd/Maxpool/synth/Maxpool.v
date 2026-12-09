//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Wed Dec  9 17:32:51 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target Maxpool.bd
//Design      : Maxpool
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Maxpool,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Maxpool,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=8,numReposBlks=8,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Maxpool.hwdef" *) 
module Maxpool
   (clk_0,
    config_in_0,
    data_out_0,
    data_out_1,
    data_out_2,
    data_out_3,
    data_out_4,
    data_out_5,
    data_out_6,
    data_out_7,
    data_out_valid_0,
    data_out_valid_1,
    data_out_valid_2,
    data_out_valid_3,
    data_out_valid_4,
    data_out_valid_5,
    data_out_valid_6,
    data_out_valid_7,
    ready_transmit_0,
    reset_0,
    row_in_0,
    row_ready_0,
    row_ready_1,
    row_ready_2,
    row_ready_3,
    row_ready_4,
    row_ready_5,
    row_ready_6,
    row_ready_7,
    row_valid_0,
    target_pixels_0,
    target_pixels_1,
    target_pixels_2,
    target_pixels_3,
    target_pixels_4,
    target_pixels_5,
    target_pixels_6,
    target_pixels_7);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET reset_0, CLK_DOMAIN Maxpool_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  input [15:0]config_in_0;
  output [1023:0]data_out_0;
  output [1023:0]data_out_1;
  output [1023:0]data_out_2;
  output [1023:0]data_out_3;
  output [1023:0]data_out_4;
  output [1023:0]data_out_5;
  output [1023:0]data_out_6;
  output [1023:0]data_out_7;
  output data_out_valid_0;
  output data_out_valid_1;
  output data_out_valid_2;
  output data_out_valid_3;
  output data_out_valid_4;
  output data_out_valid_5;
  output data_out_valid_6;
  output data_out_valid_7;
  input ready_transmit_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset_0;
  input [1023:0]row_in_0;
  output row_ready_0;
  output row_ready_1;
  output row_ready_2;
  output row_ready_3;
  output row_ready_4;
  output row_ready_5;
  output row_ready_6;
  output row_ready_7;
  input row_valid_0;
  output [9:0]target_pixels_0;
  output [9:0]target_pixels_1;
  output [9:0]target_pixels_2;
  output [9:0]target_pixels_3;
  output [9:0]target_pixels_4;
  output [9:0]target_pixels_5;
  output [9:0]target_pixels_6;
  output [9:0]target_pixels_7;

  wire clk_0;
  wire [15:0]config_in_0;
  wire [1023:0]data_out_0;
  wire [1023:0]data_out_1;
  wire [1023:0]data_out_2;
  wire [1023:0]data_out_3;
  wire [1023:0]data_out_4;
  wire [1023:0]data_out_5;
  wire [1023:0]data_out_6;
  wire [1023:0]data_out_7;
  wire data_out_valid_0;
  wire data_out_valid_1;
  wire data_out_valid_2;
  wire data_out_valid_3;
  wire data_out_valid_4;
  wire data_out_valid_5;
  wire data_out_valid_6;
  wire data_out_valid_7;
  wire ready_transmit_0;
  wire reset_0;
  wire [1023:0]row_in_0;
  wire row_ready_0;
  wire row_ready_1;
  wire row_ready_2;
  wire row_ready_3;
  wire row_ready_4;
  wire row_ready_5;
  wire row_ready_6;
  wire row_ready_7;
  wire row_valid_0;
  wire [9:0]target_pixels_0;
  wire [9:0]target_pixels_1;
  wire [9:0]target_pixels_2;
  wire [9:0]target_pixels_3;
  wire [9:0]target_pixels_4;
  wire [9:0]target_pixels_5;
  wire [9:0]target_pixels_6;
  wire [9:0]target_pixels_7;

  Maxpool_Maxpool_top_0_0 Maxpool_top_0
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_0),
        .data_out_valid(data_out_valid_0),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_0),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_0));
  Maxpool_Maxpool_top_0_1 Maxpool_top_1
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_2),
        .data_out_valid(data_out_valid_2),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_2),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_2));
  Maxpool_Maxpool_top_0_2 Maxpool_top_2
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_3),
        .data_out_valid(data_out_valid_3),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_3),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_3));
  Maxpool_Maxpool_top_1_0 Maxpool_top_3
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_4),
        .data_out_valid(data_out_valid_4),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_4),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_4));
  Maxpool_Maxpool_top_0_3 Maxpool_top_4
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_5),
        .data_out_valid(data_out_valid_5),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_5),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_5));
  Maxpool_Maxpool_top_1_1 Maxpool_top_5
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_6),
        .data_out_valid(data_out_valid_6),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_6),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_6));
  Maxpool_Maxpool_top_2_0 Maxpool_top_6
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_7),
        .data_out_valid(data_out_valid_7),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_7),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_7));
  Maxpool_Maxpool_top_3_0 Maxpool_top_7
       (.clk(clk_0),
        .config_in(config_in_0),
        .data_out(data_out_1),
        .data_out_valid(data_out_valid_1),
        .ready_transmit(ready_transmit_0),
        .reset(reset_0),
        .row_in(row_in_0),
        .row_ready(row_ready_1),
        .row_valid(row_valid_0),
        .target_pixels(target_pixels_1));
endmodule
