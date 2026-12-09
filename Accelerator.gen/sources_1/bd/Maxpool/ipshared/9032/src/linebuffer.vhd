library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity linebuffer is
    generic(max_n : integer := 128;
            max_m : integer := 5
            );
    Port (  clk: in std_logic; 
            reset: in std_logic;
            
            row_in : in std_logic_vector((max_n*8)-1 downto 0);
            row_valid : in std_logic;
            row_ready : out std_logic;
            
            config_in: in std_logic_vector(15 downto 0);
            
            ready_transmit: in std_logic;
            data_valid_out: out std_logic;
            data_out : out std_logic_vector(7 downto 0)
            );
end linebuffer;
architecture Behavioral of linebuffer is
    
    type memory_t is array(0 to max_m-1) of std_logic_vector((max_n*8)-1 downto 0);
    
    signal row_m : memory_t;
    
    signal wr_ptr : integer range 0 to max_m-1 := 0;
    attribute MAX_FANOUT : STRING;
    attribute MAX_FANOUT of wr_ptr : signal is "50";
    
    signal rd_ptr : integer range 0 to max_m-1 := 0;
    signal count : integer range 0 to max_m := 0;
    signal col_count : integer range 0 to max_n-1 := 0;
    
    signal s_row_ready : std_logic;
    signal s_data_valid: std_logic;
    
    signal m_data_valid: std_logic := '0';
    
    signal Flex_N: integer range 0 to 1023 := 0;
    signal Flex_M: integer range 0 to 15 := 0;
        
begin

    Flex_N <= to_integer(unsigned(config_in(15 downto 6)));
    Flex_M <= to_integer(unsigned(config_in(5 downto 2)));
    
     
     s_row_ready <= '1' when count  < (Flex_M) else '0';
     s_data_valid <= '1' when count > 0 else '0';
     
     row_ready <= s_row_ready;
     --data_valid_out <= m_data_valid;
                
    PROCESS(CLK)
        variable v_count : integer range 0 to Max_M;
    BEGIN
        if rising_edge(clk) then
            if reset = '1' then
                wr_ptr <= 0;
                rd_ptr <= 0;
                count <= 0;
                col_count <= 0;
                m_data_valid <= '0';
                data_out <= (others => '0');
            else 
                v_count := count;
                
                if (row_valid = '1' and s_row_ready = '1') then 
                    row_m(wr_ptr) <= row_in;
                    if wr_ptr >= (Flex_M-1) then
                        wr_ptr <= 0;
                    else
                        wr_ptr <= wr_ptr + 1;
                    end if;
                    v_count := v_count + 1;
                end if;
                
                if ready_transmit = '1' then
                    if  s_data_valid = '1' then 
                        if col_count = Flex_N - 1 then
                            col_count <= 0;
                            
                            if rd_ptr >= Flex_M - 1 then
                                rd_ptr <= 0;
                            else    
                                rd_ptr <= rd_ptr + 1;
                            end if;
                            v_count := v_count - 1;
                        else
                            col_count <= col_count + 1;
                        end if;
                    end if;
                    
                    if s_data_valid = '1' then
                        data_out <= row_m(rd_ptr)((col_count*8) + 7 downto (col_count * 8));
                    else    
                        data_out <= (others => '0');
                    end if;
                    
                    data_valid_out <= s_data_valid;
                    end if;
                    
                count <= v_count;
                
            end if;
        end if;
    END PROCESS;
    
end Behavioral;