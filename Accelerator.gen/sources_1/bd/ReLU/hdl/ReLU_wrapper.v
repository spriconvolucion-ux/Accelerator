//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Wed Dec  9 17:17:35 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target ReLU_wrapper.bd
//Design      : ReLU_wrapper
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module ReLU_wrapper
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
  input clk_0;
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
  input reset_0;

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

  ReLU ReLU_i
       (.M_ready_0(M_ready_0),
        .clk_0(clk_0),
        .data_in_0(data_in_0),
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
        .data_valid_0(data_valid_0),
        .data_valid_out_0(data_valid_out_0),
        .data_valid_out_1(data_valid_out_1),
        .data_valid_out_10(data_valid_out_10),
        .data_valid_out_11(data_valid_out_11),
        .data_valid_out_2(data_valid_out_2),
        .data_valid_out_3(data_valid_out_3),
        .data_valid_out_4(data_valid_out_4),
        .data_valid_out_5(data_valid_out_5),
        .data_valid_out_6(data_valid_out_6),
        .data_valid_out_7(data_valid_out_7),
        .data_valid_out_8(data_valid_out_8),
        .data_valid_out_9(data_valid_out_9),
        .relu_ready_0(relu_ready_0),
        .relu_ready_1(relu_ready_1),
        .relu_ready_10(relu_ready_10),
        .relu_ready_11(relu_ready_11),
        .relu_ready_2(relu_ready_2),
        .relu_ready_3(relu_ready_3),
        .relu_ready_4(relu_ready_4),
        .relu_ready_5(relu_ready_5),
        .relu_ready_6(relu_ready_6),
        .relu_ready_7(relu_ready_7),
        .relu_ready_8(relu_ready_8),
        .relu_ready_9(relu_ready_9),
        .reset_0(reset_0));
endmodule
