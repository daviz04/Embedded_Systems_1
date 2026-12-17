-- Lab 4 Part 3: Testbench for MLOGIC (all 8 input combinations, 200 ns each)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MLOGIC_Sim is
end MLOGIC_Sim;

architecture Behav_MLOGIC_Sim of MLOGIC_Sim is
    -- Component declaration for MLOGIC (UUT)
    component MLOGIC
        port ( A, B, C : in  std_logic;
               Z       : out std_logic_vector(1 downto 0));
    end component;

    -- Internal signals for the testbench
    signal TA, TB, TC : std_logic := '0';
    signal TZ         : std_logic_vector(1 downto 0);

begin
    -- Instantiate the Unit Under Test
    uut: MLOGIC port map (TA, TB, TC, TZ);

    -- Stimulus process using a for loop
    tbenchy: process
        variable my_i : unsigned(2 downto 0) := "000"; -- 3-bit counter for inputs
    begin
        for i in 0 to 7 loop
            -- Assign MSB to TA, middle bit to TB, and LSB to TC
            TA <= my_i(2);
            TB <= my_i(1);
            TC <= my_i(0);

            -- Increment counter for next iteration
            my_i := my_i + 1;

            -- Hold each input combination for 200 ns
            wait for 200 ns;
        end loop;

        -- Stop stimulus after all 8 combinations finish
        wait;
    end process;
end Behav_MLOGIC_Sim;