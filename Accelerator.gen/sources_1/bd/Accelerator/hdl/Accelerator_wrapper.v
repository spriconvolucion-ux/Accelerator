//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Thu Dec 10 17:19:58 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target Accelerator_wrapper.bd
//Design      : Accelerator_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Accelerator_wrapper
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
  input clk_0;
  input clk_1;
  input clk_2;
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
  input reset_0;
  input reset_1;
  input [1023:0]row_in_0;
  output row_ready_0;
  output row_ready_1;
  input row_valid_0;
  input rst_0;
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

  Accelerator Accelerator_i
       (.AR_B_0(AR_B_0),
        .AW_A_0(AW_A_0),
        .Bias_0(Bias_0),
        .Bus_valid_Size_0(Bus_valid_Size_0),
        .CR_B_0(CR_B_0),
        .CR_B_1(CR_B_1),
        .CW_A_0(CW_A_0),
        .CW_A_1(CW_A_1),
        .Data_in_0(Data_in_0),
        .M_ready_0(M_ready_0),
        .Padding_0(Padding_0),
        .Stride_0(Stride_0),
        .clk_0(clk_0),
        .clk_1(clk_1),
        .clk_2(clk_2),
        .config_in_0(config_in_0),
        .data_in_1(data_in_1),
        .data_out_0(data_out_0),
        .data_out_1(data_out_1),
        .data_out_2(data_out_2),
        .data_out_3(data_out_3),
        .data_out_4(data_out_4),
        .data_out_5(data_out_5),
        .data_out_valid_0(data_out_valid_0),
        .data_out_valid_1(data_out_valid_1),
        .data_valid_0(data_valid_0),
        .data_valid_out_0(data_valid_out_0),
        .data_valid_out_1(data_valid_out_1),
        .kernel_0(kernel_0),
        .ready_transmit_0(ready_transmit_0),
        .relu_ready_0(relu_ready_0),
        .relu_ready_1(relu_ready_1),
        .reset_0(reset_0),
        .reset_1(reset_1),
        .row_in_0(row_in_0),
        .row_ready_0(row_ready_0),
        .row_ready_1(row_ready_1),
        .row_valid_0(row_valid_0),
        .rst_0(rst_0),
        .selector_0(selector_0),
        .target_pixels_0(target_pixels_0),
        .target_pixels_1(target_pixels_1));
endmodule
