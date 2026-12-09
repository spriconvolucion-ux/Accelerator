----------------------------------------------------------------------------------
-- Modulo : Maxpool_top
-- Instancia Maxpool_wrapper (Verilog) y multiplexa las salidas de sus 8 canales
-- (data_out, data_out_valid y target_pixels) usando mux_sel.
-- row_ready se combina con AND porque row_in_0 y row_valid_0 son comunes.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MUX_Maxpool is
    port (
        -- Reloj y reset
        clk_0            : in  std_logic;
        reset_0          : in  std_logic;

        -- Configuracion
        config_in_0      : in  std_logic_vector(15 downto 0);

        -- Entrada de filas
        row_in_0         : in  std_logic_vector(1023 downto 0);
        row_valid_0      : in  std_logic;
        row_ready        : out std_logic;

        -- Seleccion del canal de salida (0 a 7)
        mux_sel          : in  std_logic_vector(2 downto 0);

        -- Salidas multiplexadas
        ready_transmit_0 : in  std_logic;
        data_out         : out std_logic_vector(1023 downto 0);
        data_out_valid   : out std_logic;
        target_pixels    : out std_logic_vector(9 downto 0)
    );
end entity MUX_Maxpool;

architecture Structural of MUX_Maxpool is

    component Maxpool_wrapper
        port (
            clk_0            : in  std_logic;
            config_in_0      : in  std_logic_vector(15 downto 0);
            data_out_0       : out std_logic_vector(1023 downto 0);
            data_out_1       : out std_logic_vector(1023 downto 0);
            data_out_2       : out std_logic_vector(1023 downto 0);
            data_out_3       : out std_logic_vector(1023 downto 0);
            data_out_4       : out std_logic_vector(1023 downto 0);
            data_out_5       : out std_logic_vector(1023 downto 0);
            data_out_6       : out std_logic_vector(1023 downto 0);
            data_out_7       : out std_logic_vector(1023 downto 0);
            data_out_valid_0 : out std_logic;
            data_out_valid_1 : out std_logic;
            data_out_valid_2 : out std_logic;
            data_out_valid_3 : out std_logic;
            data_out_valid_4 : out std_logic;
            data_out_valid_5 : out std_logic;
            data_out_valid_6 : out std_logic;
            data_out_valid_7 : out std_logic;
            ready_transmit_0 : in  std_logic;
            reset_0          : in  std_logic;
            row_in_0         : in  std_logic_vector(1023 downto 0);
            row_ready_0      : out std_logic;
            row_ready_1      : out std_logic;
            row_ready_2      : out std_logic;
            row_ready_3      : out std_logic;
            row_ready_4      : out std_logic;
            row_ready_5      : out std_logic;
            row_ready_6      : out std_logic;
            row_ready_7      : out std_logic;
            row_valid_0      : in  std_logic;
            target_pixels_0  : out std_logic_vector(9 downto 0);
            target_pixels_1  : out std_logic_vector(9 downto 0);
            target_pixels_2  : out std_logic_vector(9 downto 0);
            target_pixels_3  : out std_logic_vector(9 downto 0);
            target_pixels_4  : out std_logic_vector(9 downto 0);
            target_pixels_5  : out std_logic_vector(9 downto 0);
            target_pixels_6  : out std_logic_vector(9 downto 0);
            target_pixels_7  : out std_logic_vector(9 downto 0)
        );
    end component;

    type data_array_t   is array (0 to 7) of std_logic_vector(1023 downto 0);
    type pixels_array_t is array (0 to 7) of std_logic_vector(9 downto 0);

    signal data_out_i       : data_array_t;
    signal target_pixels_i  : pixels_array_t;
    signal data_out_valid_i : std_logic_vector(7 downto 0);
    signal row_ready_i      : std_logic_vector(7 downto 0);
    signal sel              : integer range 0 to 7;

begin

    u_maxpool : Maxpool_wrapper
        port map (
            -- Entradas
            clk_0            => clk_0,
            reset_0          => reset_0,
            config_in_0      => config_in_0,
            row_in_0         => row_in_0,
            row_valid_0      => row_valid_0,
            ready_transmit_0 => ready_transmit_0,

            -- data_out
            data_out_0       => data_out_i(0),
            data_out_1       => data_out_i(1),
            data_out_2       => data_out_i(2),
            data_out_3       => data_out_i(3),
            data_out_4       => data_out_i(4),
            data_out_5       => data_out_i(5),
            data_out_6       => data_out_i(6),
            data_out_7       => data_out_i(7),

            -- data_out_valid
            data_out_valid_0 => data_out_valid_i(0),
            data_out_valid_1 => data_out_valid_i(1),
            data_out_valid_2 => data_out_valid_i(2),
            data_out_valid_3 => data_out_valid_i(3),
            data_out_valid_4 => data_out_valid_i(4),
            data_out_valid_5 => data_out_valid_i(5),
            data_out_valid_6 => data_out_valid_i(6),
            data_out_valid_7 => data_out_valid_i(7),

            -- row_ready
            row_ready_0      => row_ready_i(0),
            row_ready_1      => row_ready_i(1),
            row_ready_2      => row_ready_i(2),
            row_ready_3      => row_ready_i(3),
            row_ready_4      => row_ready_i(4),
            row_ready_5      => row_ready_i(5),
            row_ready_6      => row_ready_i(6),
            row_ready_7      => row_ready_i(7),

            -- target_pixels
            target_pixels_0  => target_pixels_i(0),
            target_pixels_1  => target_pixels_i(1),
            target_pixels_2  => target_pixels_i(2),
            target_pixels_3  => target_pixels_i(3),
            target_pixels_4  => target_pixels_i(4),
            target_pixels_5  => target_pixels_i(5),
            target_pixels_6  => target_pixels_i(6),
            target_pixels_7  => target_pixels_i(7)
        );

    ------------------------------------------------------------------------------
    -- MUX 8 a 1 (combinacional)
    ------------------------------------------------------------------------------
    sel            <= to_integer(unsigned(mux_sel));

    data_out       <= data_out_i(sel);
    data_out_valid <= data_out_valid_i(sel);
    target_pixels  <= target_pixels_i(sel);

    -- Solo se acepta una fila cuando los 8 canales estan listos
    row_ready      <= '1' when row_ready_i = x"FF" else '0';

end architecture Structural;