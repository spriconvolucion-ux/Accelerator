library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Maxpool_top is
    generic(
        Max_M : integer := 5;
        Max_N : integer := 128;
        Max_S : integer := 3
    );
    
    Port (clk : in std_logic; 
          reset: in std_logic;
          config_in : in std_logic_vector(15 downto 0);
          row_in: in std_logic_vector((Max_N*8)-1 downto 0);
          row_valid: in std_logic;
          ready_transmit: in std_logic;
          row_ready: out std_logic;
          data_out : out std_logic_vector((Max_N*8-1) downto 0);
          data_out_valid: out std_logic;
          target_pixels: out std_logic_vector(9 downto 0));
end Maxpool_top;

architecture Behavioral of Maxpool_top is
    
    component linebuffer is
        generic(max_n : integer := 568;
                max_m : integer := 3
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
    end component;
    
    component Maxpool_OP is
            generic(
                    Max_M : integer := 3;
                    Max_N : integer := 568;
                    Max_S : integer := 2
                    );
            port(
                clk      : in  std_logic;
                reset    : in  std_logic;
                data_valid  : in  std_logic;
                config_in : in std_logic_vector(15 downto 0);
                data_in: in std_logic_vector(7 downto 0);
                ready_transmit: in std_logic;        
                data_out : out std_logic_vector(7 downto 0);
                data_out_valid: out std_logic
                );
    end component;
    
    component Ser_Par is
          generic(
          max_n : integer := 568;
          max_m : integer := 3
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
    end component;
    
    
    signal s_lb_data : std_logic_vector(7 downto 0);
    signal s_lb_data_valid: std_logic; 
    
    signal s_mp_data : std_logic_vector(7 downto 0);
    signal s_mp_data_valid: std_logic;
    
begin
        
    u_linebuffer: linebuffer
        generic map(
                    max_n => max_n,
                    max_m => max_m)
        port map(
                clk => clk,
                reset => reset,
                row_in => row_in,
                row_valid => row_valid,
                row_ready => row_ready,
                config_in => config_in,
                ready_transmit => ready_transmit,
                data_valid_out => s_lb_data_valid,
                data_out => s_lb_data
                );
                
    u_maxpool: Maxpool_OP
        generic map(
                    Max_M => Max_M,
                    Max_N => Max_N,
                    Max_S => Max_s
                    )
        port map(
                 clk => clk,
                 reset => reset,
                 data_valid => s_lb_data_valid,
                 config_in => config_in,
                 data_in => s_lb_data,
                 ready_transmit => ready_transmit,
                 data_out => s_mp_data,
                 data_out_valid => s_mp_data_valid  
                 );
                 
     u_ser_par: Ser_Par
        generic map(
                    Max_M => Max_M,
                    Max_n => Max_N
                    )
        port map(
                 clk => clk,
                 reset => reset,
                 config_in => config_in,
                 data_in => s_mp_data,
                 data_valid => s_mp_data_valid,
                 ready_transmit => ready_transmit,
                 data_out => data_out,
                 data_out_valid=> data_out_valid,
                 target_pixels_port => target_pixels
                 );
    

end Behavioral;