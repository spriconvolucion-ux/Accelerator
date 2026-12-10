// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 10 14:35:10 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Accelerator/ip/Accelerator_MUX_Maxpool_0_0/Accelerator_MUX_Maxpool_0_0_stub.v
// Design      : Accelerator_MUX_Maxpool_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "Accelerator_MUX_Maxpool_0_0,MUX_Maxpool,{}" *) (* CORE_GENERATION_INFO = "Accelerator_MUX_Maxpool_0_0,MUX_Maxpool,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=MUX_Maxpool,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "module_ref" *) (* X_CORE_INFO = "MUX_Maxpool,Vivado 2024.2" *) 
module Accelerator_MUX_Maxpool_0_0(clk_0, reset_0, config_in_0, row_in_0, 
  row_valid_0, row_ready, mux_sel, ready_transmit_0, data_out, data_out_valid, target_pixels)
/* synthesis syn_black_box black_box_pad_pin="clk_0,reset_0,config_in_0[15:0],row_in_0[1023:0],row_valid_0,row_ready,mux_sel[2:0],ready_transmit_0,data_out[1023:0],data_out_valid,target_pixels[9:0]" */;
  input clk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 reset_0 RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME reset_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset_0;
  input [15:0]config_in_0;
  input [1023:0]row_in_0;
  input row_valid_0;
  output row_ready;
  input [2:0]mux_sel;
  input ready_transmit_0;
  output [1023:0]data_out;
  output data_out_valid;
  output [9:0]target_pixels;
endmodule
