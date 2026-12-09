// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed Dec  9 17:34:00 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Accelerator/ip/Accelerator_MUX_ReLU_0_0/Accelerator_MUX_ReLU_0_0_stub.v
// Design      : Accelerator_MUX_ReLU_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "Accelerator_MUX_ReLU_0_0,MUX_ReLU,{}" *) (* CORE_GENERATION_INFO = "Accelerator_MUX_ReLU_0_0,MUX_ReLU,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=MUX_ReLU,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "MUX_ReLU,Vivado 2024.2" *) 
module Accelerator_MUX_ReLU_0_0(clk_0, reset_0, data_in_0, data_valid_0, 
  relu_ready, mux_sel, M_ready_0, data_out, data_valid_out)
/* synthesis syn_black_box black_box_pad_pin="clk_0,reset_0,data_in_0[1023:0],data_valid_0,relu_ready,mux_sel[3:0],M_ready_0,data_out[1023:0],data_valid_out" */;
  input clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_0 RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_0;
  input [1023:0]data_in_0;
  input data_valid_0;
  output relu_ready;
  input [3:0]mux_sel;
  input M_ready_0;
  output [1023:0]data_out;
  output data_valid_out;
endmodule
