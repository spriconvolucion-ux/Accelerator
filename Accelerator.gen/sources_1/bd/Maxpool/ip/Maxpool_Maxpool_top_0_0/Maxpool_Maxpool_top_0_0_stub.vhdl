-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Wed Dec  9 17:33:49 2026
-- Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/Maxpool/ip/Maxpool_Maxpool_top_0_0/Maxpool_Maxpool_top_0_0_stub.vhdl
-- Design      : Maxpool_Maxpool_top_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Maxpool_Maxpool_top_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    config_in : in STD_LOGIC_VECTOR ( 15 downto 0 );
    row_in : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    row_valid : in STD_LOGIC;
    ready_transmit : in STD_LOGIC;
    row_ready : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 1023 downto 0 );
    data_out_valid : out STD_LOGIC;
    target_pixels : out STD_LOGIC_VECTOR ( 9 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of Maxpool_Maxpool_top_0_0 : entity is "Maxpool_Maxpool_top_0_0,Maxpool_top,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of Maxpool_Maxpool_top_0_0 : entity is "Maxpool_Maxpool_top_0_0,Maxpool_top,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=Maxpool_top,x_ipVersion=1.0,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Max_M=5,Max_N=128,Max_S=3}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of Maxpool_Maxpool_top_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of Maxpool_Maxpool_top_0_0 : entity is "package_project";
end Maxpool_Maxpool_top_0_0;

architecture stub of Maxpool_Maxpool_top_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,reset,config_in[15:0],row_in[1023:0],row_valid,ready_transmit,row_ready,data_out[1023:0],data_out_valid,target_pixels[9:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN Maxpool_clk_0, INSERT_VIP 0";
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "Maxpool_top,Vivado 2024.2";
begin
end;
