// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 10 14:37:26 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Convolution/ip/Convolution_Convolution_0_3/Convolution_Convolution_0_3_stub.v
// Design      : Convolution_Convolution_0_3
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "Convolution_Convolution_0_3,Convolution,{}" *) (* core_generation_info = "Convolution_Convolution_0_3,Convolution,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=hola,x_ipName=Convolution,x_ipVersion=1.0,x_ipCoreRevision=5,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Data_length=128,Bias_length=8,reset_polarity=1,Pad_value=0}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "package_project" *) (* x_core_info = "Convolution,Vivado 2024.2" *) 
module Convolution_Convolution_0_3(clk, selector, rst, AW_A, AR_B, Bus_valid_Size, 
  Padding, kernel, Stride, CW_A, CR_B, Data_in, Bias, data_out)
/* synthesis syn_black_box black_box_pad_pin="selector,rst,AW_A,AR_B,Bus_valid_Size[2:0],Padding[1:0],kernel[1:0],Stride[1:0],CW_A,CR_B,Data_in[1023:0],Bias[7:0],data_out[4223:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Convolution_clk_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  input selector;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst;
  input AW_A;
  input AR_B;
  input [2:0]Bus_valid_Size;
  input [1:0]Padding;
  input [1:0]kernel;
  input [1:0]Stride;
  output CW_A;
  output CR_B;
  input [1023:0]Data_in;
  input [7:0]Bias;
  output [4223:0]data_out;
endmodule
