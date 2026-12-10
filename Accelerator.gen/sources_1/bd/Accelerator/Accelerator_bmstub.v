// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module Accelerator (
  AR_B_0_0,
  AW_A_0_0,
  CR_B_0,
  CW_A_0,
  Data_in_0_0,
  clk_0_0,
  data_out_0,
  mux_sel_0,
  reset_0,
  selector_0_0,
  data_out_1,
  data_valid_out_0,
  relu_ready_0,
  config_in_0_0,
  data_out_2,
  data_out_valid_0,
  row_ready_0,
  target_pixels_0,
  mux_sel_1,
  mux_sel_2
);

  (* X_INTERFACE_IGNORE = "true" *)
  input AR_B_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input AW_A_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]Data_in_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input clk_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [3:0]mux_sel_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET_0 RST" *)
  (* X_INTERFACE_MODE = "slave RST.RESET_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input reset_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input selector_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [15:0]config_in_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [9:0]target_pixels_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [2:0]mux_sel_1;
  (* X_INTERFACE_IGNORE = "true" *)
  input [3:0]mux_sel_2;

  // stub module has no contents

endmodule
