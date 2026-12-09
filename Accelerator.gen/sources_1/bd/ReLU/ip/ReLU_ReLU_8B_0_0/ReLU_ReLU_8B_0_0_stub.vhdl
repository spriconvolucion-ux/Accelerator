-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Wed Dec  9 17:18:13 2026
-- Host        : DESKTOP-9PFEJV3 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/liese_3/Documents/Convolucion/ProyectosVivado/Accelerator/Accelerator.gen/sources_1/bd/ReLU/ip/ReLU_ReLU_8B_0_0/ReLU_ReLU_8B_0_0_stub.vhdl
-- Design      : ReLU_ReLU_8B_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z020clg400-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity ReLU_ReLU_8B_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    data_in : in STD_LOGIC_VECTOR ( 1023 downto 0 );
    data_valid : in STD_LOGIC;
    relu_ready : out STD_LOGIC;
    data_out : out STD_LOGIC_VECTOR ( 1023 downto 0 );
    data_valid_out : out STD_LOGIC;
    M_ready : in STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of ReLU_ReLU_8B_0_0 : entity is "ReLU_ReLU_8B_0_0,ReLU_8B,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of ReLU_ReLU_8B_0_0 : entity is "ReLU_ReLU_8B_0_0,ReLU_8B,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=user,x_ipName=ReLU_8B,x_ipVersion=1.0,x_ipCoreRevision=2,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,Num_bytes=128}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of ReLU_ReLU_8B_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of ReLU_ReLU_8B_0_0 : entity is "package_project";
end ReLU_ReLU_8B_0_0;

architecture stub of ReLU_ReLU_8B_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,reset,data_in[1023:0],data_valid,relu_ready,data_out[1023:0],data_valid_out,M_ready";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET reset, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN ReLU_clk_0, INSERT_VIP 0";
  attribute x_interface_info of reset : signal is "xilinx.com:signal:reset:1.0 reset RST";
  attribute x_interface_mode of reset : signal is "slave reset";
  attribute x_interface_parameter of reset : signal is "XIL_INTERFACENAME reset, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "ReLU_8B,Vivado 2024.2";
begin
end;
