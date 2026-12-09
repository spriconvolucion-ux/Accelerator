// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module Convolution (
  AR_B_0,
  AW_A_0,
  Bias_0,
  Bus_valid_Size_0,
  Data_in_0,
  Padding_0,
  Stride_0,
  clk_0,
  kernel_0,
  rst_0,
  selector_0,
  CR_B_0,
  CW_A_0,
  data_out_0,
  CR_B_1,
  CW_A_1,
  data_out_1,
  CR_B_2,
  CW_A_2,
  data_out_2,
  CR_B_3,
  CW_A_3,
  data_out_3,
  CR_B_4,
  CW_A_4,
  data_out_4,
  CR_B_5,
  CW_A_5,
  data_out_5,
  CR_B_6,
  CW_A_6,
  data_out_6,
  CR_B_7,
  CW_A_7,
  data_out_7,
  CR_B_8,
  CW_A_8,
  data_out_8,
  CR_B_9,
  CW_A_9,
  data_out_9,
  CR_B_10,
  CW_A_10,
  data_out_10,
  CR_B_11,
  CW_A_11,
  data_out_11,
  CR_B_12,
  CW_A_12,
  data_out_12,
  CR_B_13,
  CW_A_13,
  data_out_13,
  CR_B_14,
  CW_A_14,
  data_out_14,
  CR_B_15,
  CW_A_15,
  data_out_15
);

  (* X_INTERFACE_IGNORE = "true" *)
  input AR_B_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input AW_A_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [7:0]Bias_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [2:0]Bus_valid_Size_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]Data_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]Padding_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]Stride_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Convolution_clk_0, ASSOCIATED_RESET rst_0, INSERT_VIP 0" *)
  input clk_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]kernel_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RST_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input rst_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input selector_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_11;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_11;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_11;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_12;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_12;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_12;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_13;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_13;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_13;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_14;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_14;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_14;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_15;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_15;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_15;

  // stub module has no contents

endmodule
