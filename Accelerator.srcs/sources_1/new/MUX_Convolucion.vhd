----------------------------------------------------------------------------------
-- Modulo : MUX_Accelerator
-- Instancia Accelerator_wrapper (Verilog) y multiplexa sus 12 canales de salida
-- (CW_A, CR_B y data_out) usando mux_sel. Los valores 12 a 15 de mux_sel no
-- corresponden a ningun canal y dan salidas en cero.
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MUX_Convolucion is
    port (
        -- Reloj y reset
        clk_0            : in  std_logic;
        reset            : in  std_logic;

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

        -- Seleccion del canal de salida (0 a 11)
        mux_sel          : in  std_logic_vector(3 downto 0);

        -- Salidas multiplexadas
        CW_A             : out std_logic;
        CR_B             : out std_logic;
        data_out         : out std_logic_vector(4223 downto 0)
    );
end entity MUX_Convolucion;

architecture Structural of MUX_Convolucion is

    component Accelerator_wrapper
        port (
            AR_B_0           : in  std_logic;
            AW_A_0           : in  std_logic;
            Bias_0           : in  std_logic_vector(7 downto 0);
            Bus_valid_Size_0 : in  std_logic_vector(2 downto 0);
            CR_B_0           : out std_logic;
            CR_B_1           : out std_logic;
            CR_B_10          : out std_logic;
            CR_B_11          : out std_logic;
            CR_B_2           : out std_logic;
            CR_B_3           : out std_logic;
            CR_B_4           : out std_logic;
            CR_B_5           : out std_logic;
            CR_B_6           : out std_logic;
            CR_B_7           : out std_logic;
            CR_B_8           : out std_logic;
            CR_B_9           : out std_logic;
            CW_A_0           : out std_logic;
            CW_A_1           : out std_logic;
            CW_A_10          : out std_logic;
            CW_A_11          : out std_logic;
            CW_A_2           : out std_logic;
            CW_A_3           : out std_logic;
            CW_A_4           : out std_logic;
            CW_A_5           : out std_logic;
            CW_A_6           : out std_logic;
            CW_A_7           : out std_logic;
            CW_A_8           : out std_logic;
            CW_A_9           : out std_logic;
            Data_in_0        : in  std_logic_vector(1023 downto 0);
            Padding_0        : in  std_logic_vector(1 downto 0);
            Stride_0         : in  std_logic_vector(1 downto 0);
            clk_0            : in  std_logic;
            data_out_0       : out std_logic_vector(4223 downto 0);
            data_out_1       : out std_logic_vector(4223 downto 0);
            data_out_10      : out std_logic_vector(4223 downto 0);
            data_out_11      : out std_logic_vector(4223 downto 0);
            data_out_2       : out std_logic_vector(4223 downto 0);
            data_out_3       : out std_logic_vector(4223 downto 0);
            data_out_4       : out std_logic_vector(4223 downto 0);
            data_out_5       : out std_logic_vector(4223 downto 0);
            data_out_6       : out std_logic_vector(4223 downto 0);
            data_out_7       : out std_logic_vector(4223 downto 0);
            data_out_8       : out std_logic_vector(4223 downto 0);
            data_out_9       : out std_logic_vector(4223 downto 0);
            kernel_0         : in  std_logic_vector(1 downto 0);
            reset            : in  std_logic;
            selector_0       : in  std_logic
        );
    end component;

    type data_array_t is array (0 to 11) of std_logic_vector(4223 downto 0);

    signal data_out_i : data_array_t;
    signal CW_A_i     : std_logic_vector(11 downto 0);
    signal CR_B_i     : std_logic_vector(11 downto 0);
    signal sel        : integer range 0 to 11;
    signal sel_ok     : boolean;

begin

    u_accelerator : Accelerator_wrapper
        port map (
            -- Entradas
            clk_0            => clk_0,
            reset            => reset,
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
            data_out_11      => data_out_i(11)
        );

    ------------------------------------------------------------------------------
    -- MUX 12 a 1 (combinacional)
    ------------------------------------------------------------------------------
    sel_ok   <= unsigned(mux_sel) < 12;
    sel      <= to_integer(unsigned(mux_sel)) when unsigned(mux_sel) < 12 else 0;

    CW_A     <= CW_A_i(sel)     when sel_ok else '0';
    CR_B     <= CR_B_i(sel)     when sel_ok else '0';
    data_out <= data_out_i(sel) when sel_ok else (others => '0');

end architecture Structural;