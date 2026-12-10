// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module Accelerator (
  AR_B_0,
  AW_A_0,
  Bias_0,
  Bus_valid_Size_0,
  CR_B_0,
  CW_A_0,
  Data_in_0,
  Padding_0,
  Stride_0,
  clk_0,
  data_out_0,
  kernel_0,
  rst_0,
  selector_0,
  CR_B_1,
  CW_A_1,
  data_out_1,
  clk_1,
  config_in_0,
  data_out_2,
  data_out_valid_0,
  ready_transmit_0,
  reset_0,
  row_in_0,
  row_ready_0,
  row_valid_0,
  target_pixels_0,
  data_out_3,
  data_out_valid_1,
  row_ready_1,
  target_pixels_1,
  M_ready_0,
  clk_2,
  data_in_1,
  data_out_4,
  data_valid_0,
  data_valid_out_0,
  relu_ready_0,
  reset_1,
  data_out_5,
  data_valid_out_1,
  relu_ready_1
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
  output CR_B_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]Data_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]Padding_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]Stride_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Accelerator_clk_0, ASSOCIATED_RESET rst_0, INSERT_VIP 0" *)
  input clk_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1:0]kernel_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RST_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RST_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RST_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input rst_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input selector_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_1;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_1 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_1" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_1, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Accelerator_clk_1, ASSOCIATED_RESET reset_0, INSERT_VIP 0" *)
  input clk_1;
  (* X_INTERFACE_IGNORE = "true" *)
  input [15:0]config_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input ready_transmit_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RESET_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input reset_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]row_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input row_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_1;
  (* X_INTERFACE_IGNORE = "true" *)
  input M_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_2 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_2" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_2, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Accelerator_clk_2, ASSOCIATED_RESET reset_1, INSERT_VIP 0" *)
  input clk_2;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]data_in_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_4;
  (* X_INTERFACE_IGNORE = "true" *)
  input data_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_1 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RESET_1" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_1, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input reset_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_1;

  // stub module has no contents

endmodule
