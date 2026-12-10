library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.numeric_std.all;

entity Ser_Par is
  generic(
          max_n : integer := 128;
          max_m : integer := 5
          );
  Port (
        clk: in std_logic;
        reset: in std_logic;
        config_in: in std_logic_vector(15 downto 0);
        data_in : in std_logic_vector(7 downto 0);
        data_valid: in std_logic;
        ready_transmit: in std_logic;
        data_out: out std_logic_vector((max_n*8)-1 downto 0);
        data_out_valid: out std_logic; 
        target_pixels_port: out std_logic_vector(9 downto 0)
        );
end Ser_Par;

architecture Behavioral of Ser_Par is
    
    type row_t is array(0 to max_n-1) of std_logic_vector(7 downto 0);
    signal reg: row_t;
    
    signal Flex_N : integer range 0 to 1023 := 0;
    signal Flex_M : integer range 0 to 15 := 0;
    signal Flex_S : integer range 0 to 3 := 0;
    
    signal target_pixels : integer range 0 to 1023 := 0;
    signal count : integer range 0 to 1023 := 0;
    
    signal diff : integer := 0;
    signal diff_3 : integer := 0;
    signal diff_2 : integer := 0;
    signal diff_1  : integer := 0;
    
begin


    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                target_pixels <= 0;
                Flex_N <= 0;
                Flex_M <= 0;
                Flex_S <= 0;
                diff <= 0;
                diff_1 <= 0;
                diff_2 <= 0;
                diff_3 <= 0;
                
            else
                Flex_N <= to_integer(unsigned(config_in(15 downto 6)));
                Flex_M <= to_integer(unsigned(config_in(5 downto 2)));
                Flex_S <= to_integer(unsigned(config_in(1 downto 0)));
                if Flex_N >= Flex_M then
                    diff <= Flex_N - Flex_M;
                else 
                    diff <= 0;
                end if;
                
                diff_1 <= diff;
                diff_2 <= diff / 2;
                --diff_3 <= diff * 171;
                
                
                if Flex_N >= Flex_M then    
                    case Flex_s is
                        when 1 =>
                            target_pixels <= diff_1 + 1;
                        when 2 =>
                            target_pixels <= diff_2 + 1;
--                        when 3 =>
--                            target_pixels <= (diff_3/512) + 1;
                        when others =>
                            target_pixels <= 0;
                    end case; 
                else    
                    target_pixels <= 0;
                end if;
            end if;
        end if;
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                count <= 0;
                data_out_valid <= '0';
                for i in 0 to Max_N-1 loop
                    reg(i) <= (others => '0');
                end loop;
            elsif ready_transmit = '1' then
                data_out_valid <= '0';
                if data_valid = '1' then
                    reg(count) <= data_in;
                    if count = target_pixels - 1 then
                        count <= 0;
                        data_out_valid <= '1';
                    else
                        count <= count + 1; 
                    end if;
                end if;
            end if;
        end if;
    end process;
    
    gen_out: for i in 0 to Max_N-1 generate
        data_out((i*8)+7 downto i*8) <= reg(i);
    end generate;
    
    target_pixels_port <=std_logic_vector(to_unsigned(target_pixels,10));


end Behavioral;
