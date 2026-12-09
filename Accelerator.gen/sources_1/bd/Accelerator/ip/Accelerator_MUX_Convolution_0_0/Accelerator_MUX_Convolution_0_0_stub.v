// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed Dec  9 17:34:26 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Accelerator/ip/Accelerator_MUX_Convolution_0_0/Accelerator_MUX_Convolution_0_0_stub.v
// Design      : Accelerator_MUX_Convolution_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "Accelerator_MUX_Convolution_0_0,MUX_Convolution,{}" *) (* CORE_GENERATION_INFO = "Accelerator_MUX_Convolution_0_0,MUX_Convolution,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=MUX_Convolution,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "MUX_Convolution,Vivado 2024.2" *) 
module Accelerator_MUX_Convolution_0_0(clk_0, rst_0, selector_0, AR_B_0, AW_A_0, kernel_0, 
  Stride_0, Padding_0, Bus_valid_Size_0, Bias_0, Data_in_0, mux_sel, CW_A, CR_B, data_out)
/* synthesis syn_black_box black_box_pad_pin="clk_0,rst_0,selector_0,AR_B_0,AW_A_0,kernel_0[1:0],Stride_0[1:0],Padding_0[1:0],Bus_valid_Size_0[2:0],Bias_0[7:0],Data_in_0[1023:0],mux_sel[3:0],CW_A,CR_B,data_out[4223:0]" */;
  input clk_0;
  input rst_0;
  input selector_0;
  input AR_B_0;
  input AW_A_0;
  input [1:0]kernel_0;
  input [1:0]Stride_0;
  input [1:0]Padding_0;
  input [2:0]Bus_valid_Size_0;
  input [7:0]Bias_0;
  input [1023:0]Data_in_0;
  input [3:0]mux_sel;
  output CW_A;
  output CR_B;
  output [4223:0]data_out;
endmodule
