----------------------------------------------------------------------------------
-- Modulo : MUX_Convolution
-- Instancia Convolution_wrapper (Verilog) y multiplexa sus 16 canales de salida
-- (CW_A, CR_B y data_out) usando mux_sel.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MUX_Convolution is
    port (
        -- Reloj y reset
        clk_0            : in  std_logic;
        rst_0            : in  std_logic;

        -- Control y configuracion
        selector_0       : in  std_logic;
        AR_B_0           : in  std_logic;
        AW_A_0           : in  std_logic;
        kernel_0         : in  std_logic_vector(1 downto 0);
        Stride_0         : in  std_logic_vector(1 downto 0);
        Padding_0        : in  std_logic_vector(1 downto 0);
        Bus_valid_Size_0 : in  std_logic_vector(2 downto 0);
        Bias_0           : in  std_logic_vector(7 downto 0);

        -- Datos de entrada
        Data_in_0        : in  std_logic_vector(1023 downto 0);

        -- Seleccion del canal de salida (0 a 15)
        mux_sel          : in  std_logic_vector(3 downto 0);

        -- Salidas multiplexadas
        CW_A             : out std_logic;
        CR_B             : out std_logic;
        data_out         : out std_logic_vector(4223 downto 0)
    );
end entity MUX_Convolution;

architecture Structural of MUX_Convolution is

    component Convolution_wrapper
        port (
            AR_B_0           : in  std_logic;
            AW_A_0           : in  std_logic;
            Bias_0           : in  std_logic_vector(7 downto 0);
            Bus_valid_Size_0 : in  std_logic_vector(2 downto 0);
            CR_B_0           : out std_logic;
            CR_B_1           : out std_logic;
            CR_B_2           : out std_logic;
            CR_B_3           : out std_logic;
            CR_B_4           : out std_logic;
            CR_B_5           : out std_logic;
            CR_B_6           : out std_logic;
            CR_B_7           : out std_logic;
            CR_B_8           : out std_logic;
            CR_B_9           : out std_logic;
            CR_B_10          : out std_logic;
            CR_B_11          : out std_logic;
            CR_B_12          : out std_logic;
            CR_B_13          : out std_logic;
            CR_B_14          : out std_logic;
            CR_B_15          : out std_logic;
            CW_A_0           : out std_logic;
            CW_A_1           : out std_logic;
            CW_A_2           : out std_logic;
            CW_A_3           : out std_logic;
            CW_A_4           : out std_logic;
            CW_A_5           : out std_logic;
            CW_A_6           : out std_logic;
            CW_A_7           : out std_logic;
            CW_A_8           : out std_logic;
            CW_A_9           : out std_logic;
            CW_A_10          : out std_logic;
            CW_A_11          : out std_logic;
            CW_A_12          : out std_logic;
            CW_A_13          : out std_logic;
            CW_A_14          : out std_logic;
            CW_A_15          : out std_logic;
            Data_in_0        : in  std_logic_vector(1023 downto 0);
            Padding_0        : in  std_logic_vector(1 downto 0);
            Stride_0         : in  std_logic_vector(1 downto 0);
            clk_0            : in  std_logic;
            data_out_0       : out std_logic_vector(4223 downto 0);
            kernel_0         : in  std_logic_vector(1 downto 0);
            rst_0            : in  std_logic;
            selector_0       : in  std_logic;
            data_out_1       : out std_logic_vector(4223 downto 0);
            data_out_2       : out std_logic_vector(4223 downto 0);
            data_out_3       : out std_logic_vector(4223 downto 0);
            data_out_4       : out std_logic_vector(4223 downto 0);
            data_out_5       : out std_logic_vector(4223 downto 0);
            data_out_6       : out std_logic_vector(4223 downto 0);
            data_out_7       : out std_logic_vector(4223 downto 0);
            data_out_8       : out std_logic_vector(4223 downto 0);
            data_out_9       : out std_logic_vector(4223 downto 0);
            data_out_10      : out std_logic_vector(4223 downto 0);
            data_out_11      : out std_logic_vector(4223 downto 0);
            data_out_12      : out std_logic_vector(4223 downto 0);
            data_out_13      : out std_logic_vector(4223 downto 0);
            data_out_14      : out std_logic_vector(4223 downto 0);
            data_out_15      : out std_logic_vector(4223 downto 0)
        );
    end component;

    type data_array_t is array (0 to 15) of std_logic_vector(4223 downto 0);

    signal data_out_i : data_array_t;
    signal CW_A_i     : std_logic_vector(15 downto 0);
    signal CR_B_i     : std_logic_vector(15 downto 0);
    signal sel        : integer range 0 to 15;

begin

    u_convolution : Convolution_wrapper
        port map (
            -- Entradas
            clk_0            => clk_0,
            rst_0            => rst_0,
            selector_0       => selector_0,
            AR_B_0           => AR_B_0,
            AW_A_0           => AW_A_0,
            kernel_0         => kernel_0,
            Stride_0         => Stride_0,
            Padding_0        => Padding_0,
            Bus_valid_Size_0 => Bus_valid_Size_0,
            Bias_0           => Bias_0,
            Data_in_0        => Data_in_0,

            -- CR_B
            CR_B_0           => CR_B_i(0),
            CR_B_1           => CR_B_i(1),
            CR_B_2           => CR_B_i(2),
            CR_B_3           => CR_B_i(3),
            CR_B_4           => CR_B_i(4),
            CR_B_5           => CR_B_i(5),
            CR_B_6           => CR_B_i(6),
            CR_B_7           => CR_B_i(7),
            CR_B_8           => CR_B_i(8),
            CR_B_9           => CR_B_i(9),
            CR_B_10          => CR_B_i(10),
            CR_B_11          => CR_B_i(11),
            CR_B_12          => CR_B_i(12),
            CR_B_13          => CR_B_i(13),
            CR_B_14          => CR_B_i(14),
            CR_B_15          => CR_B_i(15),

            -- CW_A
            CW_A_0           => CW_A_i(0),
            CW_A_1           => CW_A_i(1),
            CW_A_2           => CW_A_i(2),
            CW_A_3           => CW_A_i(3),
            CW_A_4           => CW_A_i(4),
            CW_A_5           => CW_A_i(5),
            CW_A_6           => CW_A_i(6),
            CW_A_7           => CW_A_i(7),
            CW_A_8           => CW_A_i(8),
            CW_A_9           => CW_A_i(9),
            CW_A_10          => CW_A_i(10),
            CW_A_11          => CW_A_i(11),
            CW_A_12          => CW_A_i(12),
            CW_A_13          => CW_A_i(13),
            CW_A_14          => CW_A_i(14),
            CW_A_15          => CW_A_i(15),

            -- data_out
            data_out_0       => data_out_i(0),
            data_out_1       => data_out_i(1),
            data_out_2       => data_out_i(2),
            data_out_3       => data_out_i(3),
            data_out_4       => data_out_i(4),
            data_out_5       => data_out_i(5),
            data_out_6       => data_out_i(6),
            data_out_7       => data_out_i(7),
            data_out_8       => data_out_i(8),
            data_out_9       => data_out_i(9),
            data_out_10      => data_out_i(10),
            data_out_11      => data_out_i(11),
            data_out_12      => data_out_i(12),
            data_out_13      => data_out_i(13),
            data_out_14      => data_out_i(14),
            data_out_15      => data_out_i(15)
        );

    ------------------------------------------------------------------------------
    -- MUX 16 a 1 (combinacional)
    ------------------------------------------------------------------------------
    sel      <= to_integer(unsigned(mux_sel));

    CW_A     <= CW_A_i(sel);
    CR_B     <= CR_B_i(sel);
    data_out <= data_out_i(sel);

end architecture Structural;