-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Thu Dec 10 14:42:59 2026
-- Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Accelerator/ip/Accelerator_MUX_Convolution_0_0/Accelerator_MUX_Convolution_0_0_stub.vhdl
-- Design      : Accelerator_MUX_Convolution_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Accelerator_MUX_Convolution_0_0 is
  Port ( 
    clk_0 : in STD_LOGIC;
    reset : in STD_LOGIC;
    selector_0 : in STD_LOGIC;
    AR_B_0 : in STD_LOGIC;
    AW_A_0 : in STD_LOGIC;
    Data_in_0 : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    mux_sel : in STD_LOGIC_VECTOR ( 3 downto 0 );
    CW_A : out STD_LOGIC;
    CR_B : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 4223 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of Accelerator_MUX_Convolution_0_0 : entity is "Accelerator_MUX_Convolution_0_0,MUX_Convolution,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of Accelerator_MUX_Convolution_0_0 : entity is "Accelerator_MUX_Convolution_0_0,MUX_Convolution,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=MUX_Convolution,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of Accelerator_MUX_Convolution_0_0 : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of Accelerator_MUX_Convolution_0_0 : entity is "module_ref";
end Accelerator_MUX_Convolution_0_0;

architecture stub of Accelerator_MUX_Convolution_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk_0,reset,selector_0,AR_B_0,AW_A_0,Data_in_0[1023:0],mux_sel[3:0],CW_A,CR_B,data_out[4223:0]";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of reset : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "MUX_Convolution,Vivado 2024.2";
begin
end;
