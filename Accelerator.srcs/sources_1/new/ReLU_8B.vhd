library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ReLU_8B is
generic(Num_bytes : integer := 128);
Port (clk:  in std_logic;
      reset: in std_logic;
      data_in: in std_logic_vector((Num_bytes * 8)-1 downto 0);
      data_valid: in std_logic;
      relu_ready: out std_logic;
      data_out: out std_logic_vector((Num_bytes * 8)-1 downto 0);
      data_valid_out: out std_logic;
      M_ready: in std_logic
        );
end ReLU_8B;

architecture Behavioral of ReLU_8B is
    
    signal reg_data_out: std_logic_vector((Num_bytes * 8)-1 downto 0);
    signal reg_valid_out: std_logic;
    signal reg_relu_ready: std_logic;
    
begin

    reg_relu_ready <= M_ready or not reg_valid_out;
    relu_ready <= reg_relu_ready;

    process(clk, reset)
    
        --variable evaluate: signed(7 downto 0);
        variable evaluate : std_logic;
    begin
        if reset = '1' then
            reg_data_out <= (others=>'0');
            reg_valid_out <= '0';
        elsif rising_edge(clk) then
                if m_ready = '1' then
                        reg_valid_out <= '0';
                end if;
                 
                if data_valid = '1' and reg_relu_ready = '1' then
                    
                        for i in 0 to (Num_Bytes-1) loop
                            evaluate := data_in((i*8)+7);
                            if evaluate = '1' then 
                                reg_data_out((i*8)+7 downto i*8) <= (others=>'0');
                            else
                                reg_data_out((i*8)+7 downto i*8) <= data_in((i*8)+7 downto (i*8));
                            end if; 
                        end loop;
                        
                        reg_valid_out <= '1';
                    
                end if;
        end if;
      
    end process;
    
    
    data_out <= reg_data_out;
    data_valid_out <= reg_valid_out;

end Behavioral;
