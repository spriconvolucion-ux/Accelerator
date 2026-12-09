// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module Maxpool (
  clk_0,
  config_in_0,
  data_out_0,
  data_out_valid_0,
  ready_transmit_0,
  reset_0,
  row_ready_0,
  row_valid_0,
  target_pixels_0,
  row_in_0,
  data_out_1,
  data_out_valid_1,
  row_ready_1,
  target_pixels_1,
  data_out_2,
  data_out_valid_2,
  row_ready_2,
  target_pixels_2,
  data_out_3,
  data_out_valid_3,
  row_ready_3,
  target_pixels_3,
  data_out_4,
  data_out_valid_4,
  row_ready_4,
  target_pixels_4,
  data_out_5,
  data_out_valid_5,
  row_ready_5,
  target_pixels_5,
  data_out_6,
  data_out_valid_6,
  row_ready_6,
  target_pixels_6,
  data_out_7,
  data_out_valid_7,
  row_ready_7,
  target_pixels_7
);

  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.CLK_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Maxpool_clk_0, ASSOCIATED_RESET reset_0, INSERT_VIP 0" *)
  input clk_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [15:0]config_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input ready_transmit_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RESET_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input reset_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input row_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]row_in_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_3;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_4;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_5;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_6;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_7;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_7;

  // stub module has no contents

endmodule
