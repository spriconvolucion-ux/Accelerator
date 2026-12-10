library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MAX is
  Port (data_a: in std_logic_vector(7 downto 0);
        data_b: in std_logic_vector(7 downto 0); 
        result: out std_logic_vector(7 downto 0));
end MAX;

architecture Behavioral of MAX is

begin
    process(data_a, data_b)
    begin
        if signed(data_a) > signed(data_b) then
            result <= data_a;
        else    
            result <= data_b;
        end if;
    end process;

end Behavioral;
