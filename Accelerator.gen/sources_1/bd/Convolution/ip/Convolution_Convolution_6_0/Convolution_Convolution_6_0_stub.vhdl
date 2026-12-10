-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Thu Dec 10 14:37:26 2026
-- Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Convolution/ip/Convolution_Convolution_6_0/Convolution_Convolution_6_0_stub.vhdl
-- Design      : Convolution_Convolution_6_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Convolution_Convolution_6_0 is
  Port ( 
    clk : in STD_LOGIC;
    selector : in STD_LOGIC;
    rst : in STD_LOGIC;
    AW_A : in STD_LOGIC;
    AR_B : in STD_LOGIC;
    Bus_valid_Size : in STD_LOGIC_VECTOR ( 2 downto 0 );
    Padding : in STD_LOGIC_VECTOR ( 1 downto 0 );
    kernel : in STD_LOGIC_VECTOR ( 1 downto 0 );
    Stride : in STD_LOGIC_VECTOR ( 1 downto 0 );
    CW_A : out STD_LOGIC;
    CR_B : out STD_LOGIC;
    Data_in : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    Bias : in STD_LOGIC_VECTOR ( 7 downto 0 );
    data_out : out STD_LOGIC_VECTOR ( 4223 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of Convolution_Convolution_6_0 : entity is "Convolution_Convolution_6_0,Convolution,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of Convolution_Convolution_6_0 : entity is "Convolution_Convolution_6_0,Convolution,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=hola,x_ipName=Convolution,x_ipVersion=1.0,x_ipCoreRevision=5,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Data_length=128,Bias_length=8,reset_polarity=1,Pad_value=0}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of Convolution_Convolution_6_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of Convolution_Convolution_6_0 : entity is "package_project";
end Convolution_Convolution_6_0;

architecture stub of Convolution_Convolution_6_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,selector,rst,AW_A,AR_B,Bus_valid_Size[2:0],Padding[1:0],kernel[1:0],Stride[1:0],CW_A,CR_B,Data_in[1023:0],Bias[7:0],data_out[4223:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Convolution_clk_0, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "Convolution,Vivado 2024.2";
begin
end;
