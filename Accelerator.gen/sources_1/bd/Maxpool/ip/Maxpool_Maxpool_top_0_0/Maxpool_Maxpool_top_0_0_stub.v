// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed Dec  9 17:33:49 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Maxpool/ip/Maxpool_Maxpool_top_0_0/Maxpool_Maxpool_top_0_0_stub.v
// Design      : Maxpool_Maxpool_top_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "Maxpool_Maxpool_top_0_0,Maxpool_top,{}" *) (* core_generation_info = "Maxpool_Maxpool_top_0_0,Maxpool_top,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=Maxpool_top,x_ipVersion=1.0,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Max_M=5,Max_N=128,Max_S=3}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "package_project" *) (* x_core_info = "Maxpool_top,Vivado 2024.2" *) 
module Maxpool_Maxpool_top_0_0(clk, reset, config_in, row_in, row_valid, 
  ready_transmit, row_ready, data_out, data_out_valid, target_pixels)
/* synthesis syn_black_box black_box_pad_pin="reset,config_in[15:0],row_in[1023:0],row_valid,ready_transmit,row_ready,data_out[1023:0],data_out_valid,target_pixels[9:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Maxpool_clk_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset;
  input [15:0]config_in;
  input [1023:0]row_in;
  input row_valid;
  input ready_transmit;
  output row_ready;
  output [1023:0]data_out;
  output data_out_valid;
  output [9:0]target_pixels;
endmodule
