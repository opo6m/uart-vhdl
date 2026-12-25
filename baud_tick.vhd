library ieee;
use ieee.std_logic_1164.all;

entity baud_tick is
  generic (
    CLKS_PER_TICK : positive := 4    -- how many clock cycles between ticks BECAUSE MODULO 4 COUNTER
  );
  port (
    clk  : in  std_logic;
    rst  : in  std_logic;            -- synchronous, active high
    tick : out std_logic             -- '1' for exactly one cycle
  );
end entity baud_tick;

architecture rtl of baud_tick is
  signal count : natural range 0 to CLKS_PER_TICK - 1 := 0;
begin
  process (clk)
  begin
    if rising_edge(clk) then



        -- TODO: three cases, in this order:
        --   1. rst is '1'                      -> count back to 0, tick '0'
        --   2. count reached CLKS_PER_TICK - 1 -> count back to 0, tick '1'
        --   3. otherwise                       -> count up by 1,   tick '0'
        -- Use if / elsif / else, and assign signals with <=


      

      -- this is a binary counter
      -- modulo 4 counter, n-bits where 2^n-1 >= 3 (guess and check) -- side note: the 3 comes from 4 - 1

      -- since modulo 4, we need the bits to wrap around 0 - 3
      -- we need the largest value to hold 3

      -- Using 1: 2^1 - 1 >= 3  |  (1 >= 3)  |  false
      -- Using 2: 2^2 - 1 >= 3  |  (3 >= 3)  | true





      -- go from 0 -> 1 -> 2 -> 3 -> 0 wrap to 0

      -- tick acts like a separator 
      -- e.g. tick:   |       |       |       |
      --      TX:     | start | bit 0 | bit 1 | ...
      -- tick marks where one bit ends and the next begins **


      -- in this case, rst comes from a button in real life that would reset the counter
      if rst = '1' then
        count <= 0;
        tick <= '0'; 

      elsif count = CLKS_PER_TICK - 1 then -- gets to 3, need to go back to 0
        count <= 0;
        tick <= '1'; -- ** hence why tick is set to 1 here

      else 
        count <= count + 1;
        tick <= '0';

      end if;


      
  end if;



  end process;
end architecture rtl;