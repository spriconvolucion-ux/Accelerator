//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Thu Dec 10 14:34:09 2026
//Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
//Command     : generate_target Convolution.bd
//Design      : Convolution
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "Convolution,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=Convolution,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=21,numReposBlks=21,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "Convolution.hwdef" *) 
module Convolution
   (AR_B_0,
    AW_A_0,
    CR_B_0,
    CR_B_1,
    CR_B_10,
    CR_B_11,
    CR_B_12,
    CR_B_13,
    CR_B_14,
    CR_B_15,
    CR_B_2,
    CR_B_3,
    CR_B_4,
    CR_B_5,
    CR_B_6,
    CR_B_7,
    CR_B_8,
    CR_B_9,
    CW_A_0,
    CW_A_1,
    CW_A_10,
    CW_A_11,
    CW_A_12,
    CW_A_13,
    CW_A_14,
    CW_A_15,
    CW_A_2,
    CW_A_3,
    CW_A_4,
    CW_A_5,
    CW_A_6,
    CW_A_7,
    CW_A_8,
    CW_A_9,
    Data_in_0,
    clk_0,
    data_out_0,
    reset,
    selector_0,
    data_out_1,
    data_out_10,
    data_out_11,
    data_out_12,
    data_out_13,
    data_out_14,
    data_out_15,
    data_out_2,
    data_out_3,
    data_out_4,
    data_out_5,
    data_out_6,
    data_out_7,
    data_out_8,
    data_out_9);
  input AR_B_0;
  input AW_A_0;
  output CR_B_0;
  output CR_B_1;
  output CR_B_10;
  output CR_B_11;
  output CR_B_12;
  output CR_B_13;
  output CR_B_14;
  output CR_B_15;
  output CR_B_2;
  output CR_B_3;
  output CR_B_4;
  output CR_B_5;
  output CR_B_6;
  output CR_B_7;
  output CR_B_8;
  output CR_B_9;
  output CW_A_0;
  output CW_A_1;
  output CW_A_10;
  output CW_A_11;
  output CW_A_12;
  output CW_A_13;
  output CW_A_14;
  output CW_A_15;
  output CW_A_2;
  output CW_A_3;
  output CW_A_4;
  output CW_A_5;
  output CW_A_6;
  output CW_A_7;
  output CW_A_8;
  output CW_A_9;
  input [1023:0]Data_in_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.CLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.CLK_0, ASSOCIATED_RESET reset, CLK_DOMAIN Convolution_clk_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input clk_0;
  output [4223:0]data_out_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.RESET RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.RESET, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input reset;
  input selector_0;
  output [4223:0]data_out_1;
  output [4223:0]data_out_10;
  output [4223:0]data_out_11;
  output [4223:0]data_out_12;
  output [4223:0]data_out_13;
  output [4223:0]data_out_14;
  output [4223:0]data_out_15;
  output [4223:0]data_out_2;
  output [4223:0]data_out_3;
  output [4223:0]data_out_4;
  output [4223:0]data_out_5;
  output [4223:0]data_out_6;
  output [4223:0]data_out_7;
  output [4223:0]data_out_8;
  output [4223:0]data_out_9;

  wire AR_B_0;
  wire AW_A_0;
  wire CR_B_0;
  wire CR_B_1;
  wire CR_B_10;
  wire CR_B_11;
  wire CR_B_12;
  wire CR_B_13;
  wire CR_B_14;
  wire CR_B_15;
  wire CR_B_2;
  wire CR_B_3;
  wire CR_B_4;
  wire CR_B_5;
  wire CR_B_6;
  wire CR_B_7;
  wire CR_B_8;
  wire CR_B_9;
  wire CW_A_0;
  wire CW_A_1;
  wire CW_A_10;
  wire CW_A_11;
  wire CW_A_12;
  wire CW_A_13;
  wire CW_A_14;
  wire CW_A_15;
  wire CW_A_2;
  wire CW_A_3;
  wire CW_A_4;
  wire CW_A_5;
  wire CW_A_6;
  wire CW_A_7;
  wire CW_A_8;
  wire CW_A_9;
  wire [1023:0]Data_in_0;
  wire [1:0]Padding_dout;
  wire [1:0]Stride1_dout;
  wire [7:0]bias_dout;
  wire clk_0;
  wire [4223:0]data_out_0;
  wire [4223:0]data_out_1;
  wire [4223:0]data_out_10;
  wire [4223:0]data_out_11;
  wire [4223:0]data_out_12;
  wire [4223:0]data_out_13;
  wire [4223:0]data_out_14;
  wire [4223:0]data_out_15;
  wire [4223:0]data_out_2;
  wire [4223:0]data_out_3;
  wire [4223:0]data_out_4;
  wire [4223:0]data_out_5;
  wire [4223:0]data_out_6;
  wire [4223:0]data_out_7;
  wire [4223:0]data_out_8;
  wire [4223:0]data_out_9;
  wire [2:0]imagen_size_dout;
  wire [1:0]kernel3_dout;
  wire reset;
  wire selector_0;

  Convolution_Convolution_0_0 Convolution_0
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_0),
        .CW_A(CW_A_0),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_0),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_0_1 Convolution_1
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_13),
        .CW_A(CW_A_13),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_13),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_2_1 Convolution_10
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_8),
        .CW_A(CW_A_8),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_8),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_3_1 Convolution_11
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_9),
        .CW_A(CW_A_9),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_9),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_4_0 Convolution_12
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_10),
        .CW_A(CW_A_10),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_10),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_5_0 Convolution_13
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_11),
        .CW_A(CW_A_11),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_11),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_6_0 Convolution_14
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_12),
        .CW_A(CW_A_12),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_12),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_7_0 Convolution_15
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_15),
        .CW_A(CW_A_15),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_15),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_0_2 Convolution_2
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_14),
        .CW_A(CW_A_14),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_14),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_1_0 Convolution_3
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_1),
        .CW_A(CW_A_1),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_1),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_0_3 Convolution_4
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_2),
        .CW_A(CW_A_2),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_2),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_1_1 Convolution_5
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_3),
        .CW_A(CW_A_3),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_3),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_2_0 Convolution_6
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_4),
        .CW_A(CW_A_4),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_4),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_3_0 Convolution_7
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_5),
        .CW_A(CW_A_5),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_5),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_0_4 Convolution_8
       (.AR_B(clk_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_6),
        .CW_A(CW_A_6),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_6),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_Convolution_1_2 Convolution_9
       (.AR_B(AR_B_0),
        .AW_A(AW_A_0),
        .Bias(bias_dout),
        .Bus_valid_Size(imagen_size_dout),
        .CR_B(CR_B_7),
        .CW_A(CW_A_7),
        .Data_in(Data_in_0),
        .Padding(Padding_dout),
        .Stride(Stride1_dout),
        .clk(clk_0),
        .data_out(data_out_7),
        .kernel(kernel3_dout),
        .rst(reset),
        .selector(selector_0));
  Convolution_xlconstant_0_0 Padding0
       (.dout(Padding_dout));
  Convolution_xlconstant_0_2 Stride1
       (.dout(Stride1_dout));
  Convolution_xlconstant_0_3 bias
       (.dout(bias_dout));
  Convolution_xlconstant_0_4 imagen_size
       (.dout(imagen_size_dout));
  Convolution_xlconstant_0_1 kernel3
       (.dout(kernel3_dout));
endmodule
