----------------------------------------------------------------------------------
-- Modulo : Accelerator_top
-- Instancia Accelerator_wrapper (Verilog) y multiplexa sus salidas.
--
--   mux_sel   data_out                  CW_A          CR_B
--   "00"      data_out_0(1023..0)       CW_A_0        CR_B_0
--   "01"      data_out_1                relu_ready_0  data_valid_out_0
--   "10"      data_out_2                row_ready_0   data_out_valid_0
--   otros     ceros                     '0'           '0'
--
-- mux_sel (2 bits)   : MUX de este modulo.
-- mux_sel_0, mux_sel_1, mux_sel_2 : entradas del block design,
--                                   pasan directo al wrapper.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MUX_Accelerator is
    port (
        -- Reloj y reset
        clk_0_0         : in  std_logic;
        reset_0         : in  std_logic;

        -- Entradas
        AR_B_0_0        : in  std_logic;
        AW_A_0_0        : in  std_logic;
        selector_0_0    : in  std_logic;
        mux_sel_0       : in  std_logic_vector(3 downto 0);
        mux_sel_1       : in  std_logic_vector(2 downto 0);
        mux_sel_2       : in  std_logic_vector(3 downto 0);
        config_in_0_0   : in  std_logic_vector(15 downto 0);
        Data_in_0_0     : in  std_logic_vector(1023 downto 0);

        -- Seleccion de salida
        mux_sel         : in  std_logic_vector(1 downto 0);

        -- Salidas multiplexadas
        data_out        : out std_logic_vector(1023 downto 0);
        CW_A            : out std_logic;
        CR_B            : out std_logic;

        -- Salida directa
        target_pixels_0 : out std_logic_vector(9 downto 0)
    );
end entity MUX_Accelerator;

architecture Structural of MUX_Accelerator is

    component Accelerator_wrapper
        port (
            AR_B_0_0         : in  std_logic;
            AW_A_0_0         : in  std_logic;
            CR_B_0           : out std_logic;
            CW_A_0           : out std_logic;
            Data_in_0_0      : in  std_logic_vector(1023 downto 0);
            clk_0_0          : in  std_logic;
            config_in_0_0    : in  std_logic_vector(15 downto 0);
            data_out_0       : out std_logic_vector(4223 downto 0);
            data_out_1       : out std_logic_vector(1023 downto 0);
            data_out_2       : out std_logic_vector(1023 downto 0);
            data_out_valid_0 : out std_logic;
            data_valid_out_0 : out std_logic;
            mux_sel_0        : in  std_logic_vector(3 downto 0);
            mux_sel_1        : in  std_logic_vector(2 downto 0);
            mux_sel_2        : in  std_logic_vector(3 downto 0);
            relu_ready_0     : out std_logic;
            reset_0          : in  std_logic;
            row_ready_0      : out std_logic;
            selector_0_0     : in  std_logic;
            target_pixels_0  : out std_logic_vector(9 downto 0)
        );
    end component;

    signal data_out_0_i     : std_logic_vector(4223 downto 0);
    signal data_out_1_i     : std_logic_vector(1023 downto 0);
    signal data_out_2_i     : std_logic_vector(1023 downto 0);
    signal CW_A_i           : std_logic;
    signal CR_B_i           : std_logic;
    signal relu_ready_i     : std_logic;
    signal row_ready_i      : std_logic;
    signal data_valid_out_i : std_logic;
    signal data_out_valid_i : std_logic;

begin

    u_accelerator : Accelerator_wrapper
        port map (
            -- Entradas
            clk_0_0          => clk_0_0,
            reset_0          => reset_0,
            AR_B_0_0         => AR_B_0_0,
            AW_A_0_0         => AW_A_0_0,
            selector_0_0     => selector_0_0,
            mux_sel_0        => mux_sel_0,
            mux_sel_1        => mux_sel_1,
            mux_sel_2        => mux_sel_2,
            config_in_0_0    => config_in_0_0,
            Data_in_0_0      => Data_in_0_0,

            -- Datos de salida
            data_out_0       => data_out_0_i,
            data_out_1       => data_out_1_i,
            data_out_2       => data_out_2_i,
            target_pixels_0  => target_pixels_0,

            -- Banderas de escritura/lectura
            CW_A_0           => CW_A_i,
            CR_B_0           => CR_B_i,

            -- Ready
            relu_ready_0     => relu_ready_i,
            row_ready_0      => row_ready_i,

            -- Valid
            data_valid_out_0 => data_valid_out_i,
            data_out_valid_0 => data_out_valid_i
        );

    ------------------------------------------------------------------------------
    -- MUX de datos (data_out_0 truncado a 1024 bits)
    ------------------------------------------------------------------------------
    with mux_sel select data_out <=
        data_out_0_i(1023 downto 0) when "00",
        data_out_1_i                when "01",
        data_out_2_i                when "10",
        (others => '0')             when others;

    ------------------------------------------------------------------------------
    -- MUX de CW_A y senales ready
    ------------------------------------------------------------------------------
    with mux_sel select CW_A <=
        CW_A_i       when "00",
        relu_ready_i when "01",
        row_ready_i  when "10",
        '0'          when others;

    ------------------------------------------------------------------------------
    -- MUX de CR_B y senales valid
    ------------------------------------------------------------------------------
    with mux_sel select CR_B <=
        CR_B_i           when "00",
        data_valid_out_i when "01",
        data_out_valid_i when "10",
        '0'              when others;

end architecture Structural;