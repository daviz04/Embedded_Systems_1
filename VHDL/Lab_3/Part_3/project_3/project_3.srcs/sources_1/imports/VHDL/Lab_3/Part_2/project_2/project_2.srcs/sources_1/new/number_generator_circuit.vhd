----------------------------------------------------------------------------------
-- Module Name:    number_generator_circuit - Behav_number_generator
-- Project Name:   EMBS_ME701 Mini Project 2 - Lab 3 Part 2
-- Target Device:  Real Digital Boolean Board (xc7s50csga324-1)
-- Description:    Generates a repeating 10-step sequence of 4-bit binary numbers
--                 (1, 6, 2, 7, 8, 9, 3, 5, 4, 9) updated approx. every second,
--                 with an active-HIGH pause input.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Entity declaration for the number generator component
entity number_generator_circuit is
    Port ( i_clock : in  STD_LOGIC;                    -- 100 MHz system clock input
           pause   : in  STD_LOGIC;                    -- Active-HIGH pause input
           number  : out STD_LOGIC_VECTOR(3 downto 0)); -- 4-bit binary output (0 to 9)
end number_generator_circuit;

architecture Behav_number_generator of number_generator_circuit is
    signal number_temp : std_logic_vector(3 downto 0)  := "0000";      -- Holds current output number
    signal clock_1s    : std_logic;                                     -- Divided low-frequency clock
    signal mycount     : std_logic_vector(27 downto 0) := X"0000000";   -- 28-bit counter for clock division
    signal sec_9       : std_logic_vector(3 downto 0)  := "0000";      -- Step counter (0 to 9) for the sequence
begin

    -- Clock divider process: increments mycount on every rising edge of i_clock
    CLK_PROCESS: process(i_clock)
    begin
        if (rising_edge(i_clock)) then
            mycount <= mycount + 1;
        end if;
    end process;

    -- Tap bit 26 (~0.745 Hz, approx. 1.34 s period) as the step clock
    clock_1s <= mycount(26);

    -- Sequence generator process: advances through the 10-number series when pause is LOW
    number_process: process(clock_1s)
    begin
        if (rising_edge(clock_1s)) then
            if (pause = '0') then
                case (sec_9) is
                    when "0000" =>
                        number_temp <= "0001"; -- Output 1
                        sec_9 <= sec_9 + 1;
                    when "0001" =>
                        number_temp <= "0110"; -- Output 6
                        sec_9 <= sec_9 + 1;
                    when "0010" =>
                        number_temp <= "0010"; -- Output 2
                        sec_9 <= sec_9 + 1;
                    when "0011" =>
                        number_temp <= "0111"; -- Output 7
                        sec_9 <= sec_9 + 1;
                    when "0100" =>
                        number_temp <= "1000"; -- Output 8
                        sec_9 <= sec_9 + 1;
                    when "0101" =>
                        number_temp <= "1001"; -- Output 9
                        sec_9 <= sec_9 + 1;
                    when "0110" =>
                        number_temp <= "0011"; -- Output 3
                        sec_9 <= sec_9 + 1;
                    when "0111" =>
                        number_temp <= "0101"; -- Output 5
                        sec_9 <= sec_9 + 1;
                    when "1000" =>
                        number_temp <= "0100"; -- Output 4
                        sec_9 <= sec_9 + 1;
                    when "1001" =>
                        number_temp <= "1001"; -- Output 9
                        sec_9 <= "0000";       -- Loop back to step 0
                    when others =>
                        number_temp <= "0001";
                        sec_9 <= "0000";
                end case;
            end if;
        end if;
    end process;

    -- Drive the 4-bit output port from the internal register
    number <= number_temp;

end Behav_number_generator;