library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_ReLU_8B is
-- El testbench no tiene puertos
end tb_ReLU_8B;

architecture behavior of tb_ReLU_8B is

    -- Reducimos a 4 bytes para poder leer los valores hexadecimales en la simulación
    constant TEST_BYTES : integer := 4;
    constant DATA_WIDTH : integer := TEST_BYTES * 8;

    -- Declaración del componente (tu código exacto)
    component ReLU_8B
    generic(Num_bytes : integer := 568);
    Port (
        clk            : in std_logic;
        reset          : in std_logic;
        data_in        : in std_logic_vector((Num_bytes * 8)-1 downto 0);
        data_valid     : in std_logic;
        relu_ready     : out std_logic;
        data_out       : out std_logic_vector((Num_bytes * 8)-1 downto 0);
        data_valid_out : out std_logic;
        M_ready        : in std_logic
    );
    end component;

    -- Señales para conectar con el módulo
    signal clk            : std_logic := '0';
    signal reset          : std_logic := '0';
    signal data_in        : std_logic_vector(DATA_WIDTH-1 downto 0) := (others => '0');
    signal data_valid     : std_logic := '0';
    signal relu_ready     : std_logic;
    signal data_out       : std_logic_vector(DATA_WIDTH-1 downto 0);
    signal data_valid_out : std_logic;
    signal M_ready        : std_logic := '0';

    -- Definición del reloj (100 MHz)
    constant clk_period : time := 10 ns;

begin

    -- Instanciación del módulo (Device Under Test)
    uut: ReLU_8B 
    generic map (
        Num_bytes => TEST_BYTES
    )
    port map (
        clk            => clk,
        reset          => reset,
        data_in        => data_in,
        data_valid     => data_valid,
        relu_ready     => relu_ready,
        data_out       => data_out,
        data_valid_out => data_valid_out,
        M_ready        => M_ready
    );

    -- Generador de Reloj
    clk_process :process
    begin
        clk <= '0';
        wait for clk_period/2;
        clk <= '1';
        wait for clk_period/2;
    end process;

    -- Proceso de estímulos
    stim_proc: process
    begin
        -- --------------------------------------------------------
        -- 1. ESTADO INICIAL Y RESET
        -- --------------------------------------------------------
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait for clk_period;

        -- --------------------------------------------------------
        -- 2. FLUJO NORMAL CONTINUO
        -- --------------------------------------------------------
        -- La siguiente capa está lista para recibir datos
        M_ready <= '1'; 
        
        -- Enviamos un bloque con positivos y negativos
        -- Byte 3: 50   (0x32) -> Debe salir 0x32
        -- Byte 2: -10  (0xF6) -> Debe salir 0x00
        -- Byte 1: 127  (0x7F) -> Debe salir 0x7F
        -- Byte 0: -128 (0x80) -> Debe salir 0x00
        data_in <= x"32_F6_7F_80"; 
        data_valid <= '1';
        wait for clk_period;
        
        -- Enviamos otro bloque (todo positivo)
        data_in <= x"10_20_30_40";
        data_valid <= '1';
        wait for clk_period;

        -- Dejamos de enviar datos por un momento
        data_valid <= '0';
        data_in <= (others => '0');
        wait for clk_period * 2;

        -- --------------------------------------------------------
        -- 3. PRUEBA DE CONTRAPRESIÓN (BACKPRESSURE)
        -- --------------------------------------------------------
        -- Simulamos que la siguiente capa (ej. MaxPool) está ocupada
        M_ready <= '0'; 
        
        -- Enviamos un nuevo dato: 1, -1, 2, -2 (0x01_FF_02_FE)
        data_in <= x"01_FF_02_FE";
        data_valid <= '1';
        wait for clk_period;
        
        -- Como el módulo procesó el dato pero M_ready es '0', 
        -- relu_ready debe bajar a '0' en este ciclo.
        -- Simulamos que la capa anterior intenta enviar otro dato,
        -- pero debe mantenerlo porque relu_ready está en '0'.
        data_in <= x"0A_0B_0C_0D";
        wait for clk_period * 2;
        
        -- Finalmente, la siguiente capa se desocupa
        M_ready <= '1';
        wait for clk_period;
        
        -- Terminamos la transmisión
        data_valid <= '0';
        
        -- Esperamos un poco para observar la salida final
        wait for clk_period * 3;
        
        -- Fin de la simulación
        wait;
    end process;

end behavior;
