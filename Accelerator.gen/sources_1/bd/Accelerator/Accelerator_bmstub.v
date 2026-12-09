// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module Accelerator (
  clk_0_0,
  rst_0_0,
  Data_in_0_0,
  AW_A_0_0,
  AR_B_0_0,
  CW_A_0,
  CR_B_0,
  data_out_0,
  row_ready_0,
  data_out_valid_0,
  data_out_1,
  relu_ready_0,
  data_out_2,
  data_valid_out_0
);

  (* X_INTERFACE_IGNORE = "true" *)
  input clk_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input rst_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input [1023:0]Data_in_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input AW_A_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  input AR_B_0_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CW_A_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output CR_B_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [4223:0]data_out_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output row_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_out_valid_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_1;
  (* X_INTERFACE_IGNORE = "true" *)
  output relu_ready_0;
  (* X_INTERFACE_IGNORE = "true" *)
  output [1023:0]data_out_2;
  (* X_INTERFACE_IGNORE = "true" *)
  output data_valid_out_0;

  // stub module has no contents

endmodule
