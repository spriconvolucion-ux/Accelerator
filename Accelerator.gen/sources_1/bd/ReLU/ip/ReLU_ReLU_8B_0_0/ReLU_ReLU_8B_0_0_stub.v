// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Wed Dec  9 17:18:13 2026
// Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/ReLU/ip/ReLU_ReLU_8B_0_0/ReLU_ReLU_8B_0_0_stub.v
// Design      : ReLU_ReLU_8B_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg400-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "ReLU_ReLU_8B_0_0,ReLU_8B,{}" *) (* core_generation_info = "ReLU_ReLU_8B_0_0,ReLU_8B,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=ReLU_8B,x_ipVersion=1.0,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Num_bytes=128}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "package_project" *) (* x_core_info = "ReLU_8B,Vivado 2024.2" *) 
module ReLU_ReLU_8B_0_0(clk, reset, data_in, data_valid, relu_ready, 
  data_out, data_valid_out, M_ready)
/* synthesis syn_black_box black_box_pad_pin="reset,data_in[1023:0],data_valid,relu_ready,data_out[1023:0],data_valid_out,M_ready" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN ReLU_clk_0, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 reset RST" *) (* x_interface_mode = "slave reset" *) (* x_interface_parameter = "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input reset;
  input [1023:0]data_in;
  input data_valid;
  output relu_ready;
  output [1023:0]data_out;
  output data_valid_out;
  input M_ready;
endmodule
