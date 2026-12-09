----------------------------------------------------------------------------------
-- Modulo : ReLU_top
-- Instancia ReLU_wrapper (Verilog) y multiplexa las salidas de sus 12 canales
-- (data_out y data_valid_out) usando mux_sel.
-- relu_ready se combina con AND porque data_in_0 y data_valid_0 son comunes.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MUX_ReLU is
    port (
        -- Reloj y reset
        clk_0          : in  std_logic;
        reset_0        : in  std_logic;

        -- Entrada de datos
        data_in_0      : in  std_logic_vector(1023 downto 0);
        data_valid_0   : in  std_logic;
        relu_ready     : out std_logic;

        -- Seleccion del canal de salida (0 a 11)
        mux_sel        : in  std_logic_vector(3 downto 0);

        -- Salidas multiplexadas
        M_ready_0      : in  std_logic;
        data_out       : out std_logic_vector(1023 downto 0);
        data_valid_out : out std_logic
    );
end entity MUX_ReLU;

architecture Structural of MUX_ReLU is

    component ReLU_wrapper
        port (
            M_ready_0         : in  std_logic;
            clk_0             : in  std_logic;
            data_in_0         : in  std_logic_vector(1023 downto 0);
            data_out_0        : out std_logic_vector(1023 downto 0);
            data_out_1        : out std_logic_vector(1023 downto 0);
            data_out_2        : out std_logic_vector(1023 downto 0);
            data_out_3        : out std_logic_vector(1023 downto 0);
            data_out_4        : out std_logic_vector(1023 downto 0);
            data_out_5        : out std_logic_vector(1023 downto 0);
            data_out_6        : out std_logic_vector(1023 downto 0);
            data_out_7        : out std_logic_vector(1023 downto 0);
            data_out_8        : out std_logic_vector(1023 downto 0);
            data_out_9        : out std_logic_vector(1023 downto 0);
            data_out_10       : out std_logic_vector(1023 downto 0);
            data_out_11       : out std_logic_vector(1023 downto 0);
            data_valid_0      : in  std_logic;
            data_valid_out_0  : out std_logic;
            data_valid_out_1  : out std_logic;
            data_valid_out_2  : out std_logic;
            data_valid_out_3  : out std_logic;
            data_valid_out_4  : out std_logic;
            data_valid_out_5  : out std_logic;
            data_valid_out_6  : out std_logic;
            data_valid_out_7  : out std_logic;
            data_valid_out_8  : out std_logic;
            data_valid_out_9  : out std_logic;
            data_valid_out_10 : out std_logic;
            data_valid_out_11 : out std_logic;
            relu_ready_0      : out std_logic;
            relu_ready_1      : out std_logic;
            relu_ready_2      : out std_logic;
            relu_ready_3      : out std_logic;
            relu_ready_4      : out std_logic;
            relu_ready_5      : out std_logic;
            relu_ready_6      : out std_logic;
            relu_ready_7      : out std_logic;
            relu_ready_8      : out std_logic;
            relu_ready_9      : out std_logic;
            relu_ready_10     : out std_logic;
            relu_ready_11     : out std_logic;
            reset_0           : in  std_logic
        );
    end component;

    type data_array_t is array (0 to 11) of std_logic_vector(1023 downto 0);

    signal data_out_i       : data_array_t;
    signal data_valid_out_i : std_logic_vector(11 downto 0);
    signal relu_ready_i     : std_logic_vector(11 downto 0);
    signal sel              : integer range 0 to 11;

begin

    u_relu : ReLU_wrapper
        port map (
            -- Entradas
            clk_0             => clk_0,
            reset_0           => reset_0,
            data_in_0         => data_in_0,
            data_valid_0      => data_valid_0,
            M_ready_0         => M_ready_0,

            -- data_out
            data_out_0        => data_out_i(0),
            data_out_1        => data_out_i(1),
            data_out_2        => data_out_i(2),
            data_out_3        => data_out_i(3),
            data_out_4        => data_out_i(4),
            data_out_5        => data_out_i(5),
            data_out_6        => data_out_i(6),
            data_out_7        => data_out_i(7),
            data_out_8        => data_out_i(8),
            data_out_9        => data_out_i(9),
            data_out_10       => data_out_i(10),
            data_out_11       => data_out_i(11),

            -- data_valid_out
            data_valid_out_0  => data_valid_out_i(0),
            data_valid_out_1  => data_valid_out_i(1),
            data_valid_out_2  => data_valid_out_i(2),
            data_valid_out_3  => data_valid_out_i(3),
            data_valid_out_4  => data_valid_out_i(4),
            data_valid_out_5  => data_valid_out_i(5),
            data_valid_out_6  => data_valid_out_i(6),
            data_valid_out_7  => data_valid_out_i(7),
            data_valid_out_8  => data_valid_out_i(8),
            data_valid_out_9  => data_valid_out_i(9),
            data_valid_out_10 => data_valid_out_i(10),
            data_valid_out_11 => data_valid_out_i(11),

            -- relu_ready
            relu_ready_0      => relu_ready_i(0),
            relu_ready_1      => relu_ready_i(1),
            relu_ready_2      => relu_ready_i(2),
            relu_ready_3      => relu_ready_i(3),
            relu_ready_4      => relu_ready_i(4),
            relu_ready_5      => relu_ready_i(5),
            relu_ready_6      => relu_ready_i(6),
            relu_ready_7      => relu_ready_i(7),
            relu_ready_8      => relu_ready_i(8),
            relu_ready_9      => relu_ready_i(9),
            relu_ready_10     => relu_ready_i(10),
            relu_ready_11     => relu_ready_i(11)
        );

    ------------------------------------------------------------------------------
    -- MUX 12 a 1 (combinacional)
    ------------------------------------------------------------------------------
    -- Los valores 12 a 15 de mux_sel no corresponden a ningun canal
    sel            <= to_integer(unsigned(mux_sel)) when unsigned(mux_sel) < 12 else 0;

    data_out       <= data_out_i(sel);
    data_valid_out <= data_valid_out_i(sel) when unsigned(mux_sel) < 12 else '0';

    -- Solo se acepta un dato cuando los 12 canales estan listos
    relu_ready     <= '1' when relu_ready_i = x"FFF" else '0';

end architecture Structural;