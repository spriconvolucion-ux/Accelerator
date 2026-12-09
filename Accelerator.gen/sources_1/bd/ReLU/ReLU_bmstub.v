// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module ReLU (
  M_ready_0,
  clk_0,
  data_in_0,
  data_out_0,
  data_valid_0,
  data_valid_out_0,
  relu_ready_0,
  reset_0,
  data_out_1,
  data_valid_out_1,
  relu_ready_1,
  data_out_2,
  data_valid_out_2,
  relu_ready_2,
  data_out_3,
  data_valid_out_3,
  relu_ready_3,
  data_out_4,
  data_valid_out_4,
  relu_ready_4,
  data_out_5,
  data_valid_out_5,
  relu_ready_5,
  data_out_6,
  data_valid_out_6,
  relu_ready_6,
  data_out_7,
  data_valid_out_7,
  relu_ready_7,
  data_out_8,
  data_valid_out_8,
  relu_ready_8,
  data_out_9,
  data_valid_out_9,
  relu_ready_9,
  data_out_10,
  data_valid_out_10,
  relu_ready_10,
  data_out_11,
  data_valid_out_11,
  relu_ready_11
);

  (* X_INTERFACE_IGNORE = "true" *)
  input M_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN ReLU_clk_0, ASSOCIATED_RESET reset_0, INSERT_VIP 0" *)
  input clk_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]data_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input data_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RESET_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input reset_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_8;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_9;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_10;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_11;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_11;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_11;

  // stub module has no contents

endmodule
