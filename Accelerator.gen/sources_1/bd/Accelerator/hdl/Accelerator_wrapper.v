//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Fri Dec 11 13:50:56 2026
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
    CR_B_10,
    CR_B_11,
    CR_B_2,
    CR_B_3,
    CR_B_4,
    CR_B_5,
    CR_B_6,
    CR_B_7,
    CR_B_8,
    CR_B_9,
    CW_A_0,
    CW_A_1,
    CW_A_10,
    CW_A_11,
    CW_A_2,
    CW_A_3,
    CW_A_4,
    CW_A_5,
    CW_A_6,
    CW_A_7,
    CW_A_8,
    CW_A_9,
    Data_in_0,
    Padding_0,
    Stride_0,
    clk_0,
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
    kernel_0,
    reset,
    selector_0);
  input AR_B_0;
  input AW_A_0;
  input [7:0]Bias_0;
  input [2:0]Bus_valid_Size_0;
  output CR_B_0;
  output CR_B_1;
  output CR_B_10;
  output CR_B_11;
  output CR_B_2;
  output CR_B_3;
  output CR_B_4;
  output CR_B_5;
  output CR_B_6;
  output CR_B_7;
  output CR_B_8;
  output CR_B_9;
  output CW_A_0;
  output CW_A_1;
  output CW_A_10;
  output CW_A_11;
  output CW_A_2;
  output CW_A_3;
  output CW_A_4;
  output CW_A_5;
  output CW_A_6;
  output CW_A_7;
  output CW_A_8;
  output CW_A_9;
  input [1023:0]Data_in_0;
  input [1:0]Padding_0;
  input [1:0]Stride_0;
  input clk_0;
  output [4223:0]data_out_0;
  output [4223:0]data_out_1;
  output [4223:0]data_out_10;
  output [4223:0]data_out_11;
  output [4223:0]data_out_2;
  output [4223:0]data_out_3;
  output [4223:0]data_out_4;
  output [4223:0]data_out_5;
  output [4223:0]data_out_6;
  output [4223:0]data_out_7;
  output [4223:0]data_out_8;
  output [4223:0]data_out_9;
  input [1:0]kernel_0;
  input reset;
  input selector_0;

  wire AR_B_0;
  wire AW_A_0;
  wire [7:0]Bias_0;
  wire [2:0]Bus_valid_Size_0;
  wire CR_B_0;
  wire CR_B_1;
  wire CR_B_10;
  wire CR_B_11;
  wire CR_B_2;
  wire CR_B_3;
  wire CR_B_4;
  wire CR_B_5;
  wire CR_B_6;
  wire CR_B_7;
  wire CR_B_8;
  wire CR_B_9;
  wire CW_A_0;
  wire CW_A_1;
  wire CW_A_10;
  wire CW_A_11;
  wire CW_A_2;
  wire CW_A_3;
  wire CW_A_4;
  wire CW_A_5;
  wire CW_A_6;
  wire CW_A_7;
  wire CW_A_8;
  wire CW_A_9;
  wire [1023:0]Data_in_0;
  wire [1:0]Padding_0;
  wire [1:0]Stride_0;
  wire clk_0;
  wire [4223:0]data_out_0;
  wire [4223:0]data_out_1;
  wire [4223:0]data_out_10;
  wire [4223:0]data_out_11;
  wire [4223:0]data_out_2;
  wire [4223:0]data_out_3;
  wire [4223:0]data_out_4;
  wire [4223:0]data_out_5;
  wire [4223:0]data_out_6;
  wire [4223:0]data_out_7;
  wire [4223:0]data_out_8;
  wire [4223:0]data_out_9;
  wire [1:0]kernel_0;
  wire reset;
  wire selector_0;

  Accelerator Accelerator_i
       (.AR_B_0(AR_B_0),
        .AW_A_0(AW_A_0),
        .Bias_0(Bias_0),
        .Bus_valid_Size_0(Bus_valid_Size_0),
        .CR_B_0(CR_B_0),
        .CR_B_1(CR_B_1),
        .CR_B_10(CR_B_10),
        .CR_B_11(CR_B_11),
        .CR_B_2(CR_B_2),
        .CR_B_3(CR_B_3),
        .CR_B_4(CR_B_4),
        .CR_B_5(CR_B_5),
        .CR_B_6(CR_B_6),
        .CR_B_7(CR_B_7),
        .CR_B_8(CR_B_8),
        .CR_B_9(CR_B_9),
        .CW_A_0(CW_A_0),
        .CW_A_1(CW_A_1),
        .CW_A_10(CW_A_10),
        .CW_A_11(CW_A_11),
        .CW_A_2(CW_A_2),
        .CW_A_3(CW_A_3),
        .CW_A_4(CW_A_4),
        .CW_A_5(CW_A_5),
        .CW_A_6(CW_A_6),
        .CW_A_7(CW_A_7),
        .CW_A_8(CW_A_8),
        .CW_A_9(CW_A_9),
        .Data_in_0(Data_in_0),
        .Padding_0(Padding_0),
        .Stride_0(Stride_0),
        .clk_0(clk_0),
        .data_out_0(data_out_0),
        .data_out_1(data_out_1),
        .data_out_10(data_out_10),
        .data_out_11(data_out_11),
        .data_out_2(data_out_2),
        .data_out_3(data_out_3),
        .data_out_4(data_out_4),
        .data_out_5(data_out_5),
        .data_out_6(data_out_6),
        .data_out_7(data_out_7),
        .data_out_8(data_out_8),
        .data_out_9(data_out_9),
        .kernel_0(kernel_0),
        .reset(reset),
        .selector_0(selector_0));
endmodule
