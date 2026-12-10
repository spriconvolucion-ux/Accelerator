library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity Maxpool_OP is
    generic(
        Max_M : integer := 5;
        Max_N : integer := 128;
        Max_S : integer := 3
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
end Maxpool_OP;



architecture Behavioral of Maxpool_OP is
    
    component Max is
        Port (data_a: in std_logic_vector(7 downto 0);
              data_b: in std_logic_vector(7 downto 0); 
              result: out std_logic_vector(7 downto 0));
    end component;
    
    --type ram_type is array (0 to Max_N-1) of std_logic_vector(7 downto 0);
    --type mem_array is array (1 to Max_M-1) of ram_type;
    
    type s_reg  is array (0 to Max_M-1) of std_logic_vector (7 downto 0);
    type cascade_array is array (1 to Max_M-1) of std_logic_vector(7 downto 0);
    
    signal data_out_internal : std_logic_vector(7 downto 0):= (others => '0');
    attribute MAX_FANOUT : STRING;
    attribute MAX_FANOUT of data_out_internal : signal is "32";

    constant LB_W : integer := (Max_M-1)*8;
    type line_ram_t is array (0 to Max_N-1) of std_logic_vector(LB_W-1 downto 0);
    signal line_ram : line_ram_t := (others => (others => '0'));
    attribute ram_style : string;
    attribute ram_style of line_ram : signal is "block";
    
    signal ram_rd  : std_logic_vector(LB_W-1 downto 0) := (others => '0');
    signal wr_addr : integer range 0 to Max_N := 0;

    signal H_s_reg: s_reg := (others => (others => '0'));
    signal V_s_reg: s_reg := (others => (others => '0'));
    
    signal H_process_stg1: cascade_array := (others => (others => '0'));
    signal H_process_stg2: cascade_array := (others => (others => '0'));
    signal H_pipe : cascade_array := (others => (others => '0'));
    signal H_s_reg_stg2: s_reg := (others => (others => '0'));
    signal pipe_data_in : std_logic_vector(7 downto 0) := (others => '0');

    signal V_process_stg1: cascade_array := (others => (others => '0'));
    signal V_process_stg2: cascade_array := (others => (others => '0'));
    signal V_pipe : cascade_array := (others => (others => '0'));
    signal V_s_reg_stg2: s_reg := (others => (others => '0'));
    --signal V_s_reg_pipe : s_reg := (others => (others => '0'));
    signal pipe_H_out_stg2 : std_logic_vector(7 downto 0) := (others => '0');
    
    
    signal H_out: std_logic_vector(7 downto 0) := (others => '0');
    signal H_out_pipe : std_logic_vector(7 downto 0) := (others => '0');
    signal col_count: integer range 0 to Max_N := 0;
    signal row_count: integer range 0 to Max_N := 0;
    signal col_s_count: integer range 0 to Max_s := 0;
    signal row_s_count: integer range 0 to Max_s := 0;
    
    signal Flex_N: integer range 0 to 1023 := 0;
    signal Flex_M: integer range 0 to 15 := 0;
    signal Flex_S: integer range 0 to 3 := 1;
    
    signal pipe_data_valid_stg1 : std_logic := '0';
    signal pipe_col_count_stg1 : integer range 0 to Max_N := 0;
    
    signal pipe_data_valid : std_logic := '0';
    signal pipe_data_valid_2 : std_logic := '0';
    signal pipe_col_count : integer range 0 to Max_N := 0;
    signal s_data_out_valid : std_logic := '0';
    signal pipe_data_out_valid : std_logic := '0';
    signal pipe_data_out_valid_d1 : std_logic := '0';
    signal pipe_data_out_valid_d2 : std_logic := '0';
 
    
    constant MID_IDX : integer := Max_M/2;

begin
    
    Flex_N <= to_integer(unsigned(config_in(15 downto 6)));
    Flex_M <= to_integer(unsigned(config_in(5 downto 2)));
    Flex_S <= to_integer(unsigned(config_in(1 downto 0)));

    gen_max_h_stg1: for w in 1 to MID_IDX generate
        Max_1: if w = 1 generate
            Max_comp_begin: MAX
            port map(
                    data_a => data_in,
                    data_b => H_s_reg(0),
                    result => H_process_stg1(1)
                    );
        end generate Max_1;    
        
        OTHER_MAX: if w > 1 generate
            Max_comp_w: MAX
            port map(
                    data_a => H_process_stg1(w-1),
                    data_b => H_s_reg(w-1),
                    result => H_process_stg1(w)
                    );
        end generate OTHER_MAX;
        
    end generate gen_max_h_stg1;
    
    gen_max_h_stg2: for w in (MID_IDX + 1) to Max_M - 1 generate
        STG2: if w = (Max_M/2 + 1) generate        
            Max_comp_begin: MAX
            port map(
                     data_a => H_pipe(Max_M/2),
                     data_b => H_s_reg_stg2(w-1),
                     result => H_process_stg2(w)
                     );
        end generate STG2;
        
        Rest_STG2: if w > (Max_M/2 + 1) generate
            Max_comp_rest: MAX
                port map(
                     data_a => H_process_stg2(w-1),
                     data_b => H_s_reg_stg2(w-1),
                     result => H_process_stg2(w)
                     );
        end generate Rest_STG2;
        
    end generate gen_max_h_stg2;
    
    gen_max_v_stg1: for w in 1 to Max_M/2 generate
        V_Max_1: if w = 1 generate
            Max_comp_begin: MAX
            port map(
                    data_a => H_out_pipe,
                    data_b => V_s_reg(1),
                    result => V_process_stg1(1)
                    );
        end generate V_Max_1;    
        
        V_OTHER_MAX: if w > 1 generate
            Max_comp_w: MAX
            port map(
                    data_a => V_process_stg1(w-1),
                    data_b => V_s_reg(w),
                    result => V_process_stg1(w)
                    );
        end generate V_OTHER_MAX;
        
    end generate gen_max_v_stg1;    
    
    gen_max_v_stg2: for w in (Max_M/2 + 1) to Max_M-1  generate
        V_STG2: if w = (Max_M/2 + 1) generate
            Max_comp_begin: MAX
            port map(
                    data_a => V_pipe(Max_M/2),
                    data_b => V_s_reg_stg2(w),
                    result => V_process_stg2(w)
                    );
        end generate V_STG2;    
        
        V_OTHER_MAX: if w > (Max_M/2 + 1) generate
            Max_comp_w: MAX
            port map(
                    data_a => V_process_stg2(w-1),
                    data_b => V_s_reg_stg2(w),
                    result => V_process_stg2(w)
                    );
        end generate V_OTHER_MAX;
        
    end generate gen_max_v_stg2;    
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then 
                for i in 0 to Max_M-2 loop
                    H_s_reg(i)<=(others => '0');
                end loop;
            elsif ready_transmit = '1' then
                if data_valid = '1' then 
                    H_s_reg(0) <= data_in;
                    for i in 1 to Max_M-2 loop
                        H_s_reg(i) <= H_s_reg(i-1);
                    end loop;
                end if;
            end if;
        end if;
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                for i in 1 to Max_M-1 loop
                    H_pipe(i) <= (others => '0');
                    H_s_reg_stg2(i) <= (others => '0');
                end loop;
                pipe_data_in<= (others => '0');
            elsif ready_transmit = '1' then
                if data_valid = '1' then
                    for i in 1 to Max_M/2 loop
                        H_pipe(i) <= H_process_stg1(i);
                    end loop;
                    for i in Max_M/2 to Max_M-2 loop
                        H_s_reg_stg2(i) <= H_s_reg(i); 
                    end loop;
                    
                    pipe_data_in <= data_in;
                end if;
            end if;        
        end if; 
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                pipe_data_valid_stg1 <= '0';
                pipe_col_count_stg1 <= 0;
                pipe_data_valid <= '0';
                pipe_col_count <= 0;
                H_out <= (others => '0');
            elsif ready_transmit = '1' then
                pipe_data_valid_stg1 <= data_valid;
                if data_valid = '1' then
                    pipe_col_count_stg1 <= col_count;
                end if;
                
                pipe_data_valid <= pipe_data_valid_stg1;
                
                if pipe_data_valid_stg1 = '1' then
                    pipe_col_count <= pipe_col_count_stg1;
                    if (Flex_M - 1) > (Max_M/2) then
                        H_out <= H_process_stg2(Flex_M-1);
                    elsif Flex_M > 1 then
                        H_out <= H_pipe(Flex_M-1);
                    else
                        H_out <= pipe_data_in;
                    end if;
                end if;
                
            end if;
        end if;
    end process;    
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                col_count <= 0;
                row_count <= 0;
                col_s_count <= 0;
                row_s_count <= 0;
                s_data_out_valid <= '0';
                pipe_data_out_valid <= '0';
                pipe_data_out_valid_d1 <= '0';
                pipe_data_out_valid_d2 <= '0';
                
            elsif ready_transmit = '1' then
                if data_valid = '1' then
                    if col_count = Flex_N-1 then
                        col_count <= 0;
                        col_s_count <= 0;
                        
                        if row_count = Flex_N-1 then
                            row_count <= 0;
                            row_s_count <= 0;
                        else
                            row_count <= row_count + 1;
                            
                            if row_count >= Flex_M - 1 then
                                if row_s_count = Flex_S - 1 then
                                    row_s_count <= 0;
                                else
                                    row_s_count <= row_s_count + 1; 
                                end if;
                            else 
                                row_s_count <= 0; 
                            end if;
                            
                        end if;
                    else
                        col_count <= col_count + 1;
                    
                
                        if col_count >= Flex_M - 1 then
                            if col_s_count = Flex_S-1 then
                               col_s_count <= 0;
                            else
                                col_s_count <= col_s_count + 1;
                            end if;   
                        else
                            col_s_count <= 0;    
                        end if;
                    end if;
                      
                       if (col_count >=Flex_M - 1) and (row_count >= Flex_M - 1) and (row_s_count = 0) and (col_s_count = 0) then
                        s_data_out_valid <= '1';
                       else
                        s_data_out_valid <= '0';
                       end if;

                else  
                    s_data_out_valid <= '0';
                end if;
                pipe_data_out_valid <= s_data_out_valid;
                pipe_data_out_valid_d1 <= pipe_data_out_valid;
                pipe_data_out_valid_d2 <= pipe_data_out_valid_d1;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ready_transmit = '1' then
                if pipe_data_valid = '1' then
                    ram_rd   <= line_ram(pipe_col_count);
                    wr_addr  <= pipe_col_count;
                    H_out_pipe <= H_out;
                end if;
            end if;
        end if;
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                pipe_data_valid_2 <= '0';
            elsif ready_transmit = '1' then
                pipe_data_valid_2 <= pipe_data_valid;    
            end if;
        end if;
    end process;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if ready_transmit = '1' and pipe_data_valid_2 = '1' then
                line_ram(wr_addr) <= ram_rd(LB_W-9 downto 0) & H_out_pipe;
            end if;
        end if;
    end process;
    
    gen_vsreg: for i in 1 to Max_M-1 generate
        V_s_reg(i) <= ram_rd(i*8-1 downto (i-1)*8);
    end generate;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                for i in 1 to Max_M-1 loop
                    V_pipe(i) <= (others => '0');
                    V_s_reg_stg2(i) <= (others => '0');
                end loop;
                pipe_H_out_stg2 <= (others => '0');
            elsif ready_transmit = '1' then 
                if pipe_data_valid_2 = '1' then
                     for i in 1 to Max_M/2 loop
                        V_pipe(i) <= V_process_stg1(i);
                     end loop;
                     
                     for i in Max_M/2 to Max_M-1 loop
                        V_s_reg_stg2(i) <= V_s_reg(i);
                     end loop;
                     
                     pipe_H_out_stg2 <= H_out_pipe;
                     
                end if;
            end if;
        end if; 
    end process;

    process(clk)
    begin 
        if rising_edge(clk) then
            if reset = '1' then
                data_out_internal <= (others => '0');
                data_out_valid <= '0';
            elsif ready_transmit = '1' then
                if (Flex_M  - 1) > (Max_M/2) then
                    data_out_internal <= V_process_stg2(Flex_M-1);
                elsif Flex_M > 1 then   
                    data_out_internal <= V_pipe(Flex_M-1);
                else
                    data_out_internal <= pipe_H_out_stg2;
                end if; 
                
                data_out_valid <= pipe_data_out_valid_d2;
                
            end if;
        end if;
    end process;
    
    data_out <= data_out_internal; 
       
end Behavioral;