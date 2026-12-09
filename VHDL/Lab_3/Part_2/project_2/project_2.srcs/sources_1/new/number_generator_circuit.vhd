----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.12.2026 23:09:33
-- Design Name: 
-- Module Name: number_generator_circuit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity number_generator_circuit is
    Port ( i_clock : in STD_LOGIC;
           pause : in STD_LOGIC;
           number : out STD_LOGIC_VECTOR(3 downto 0));
end number_generator_circuit;

architecture Behav_number_generator of number_generator_circuit is
signal number_temp: std_logic_vector(3 downto 0):= "0000"; -- temporal number to operate
signal clock_1s: std_logic; -- Clock adjusted for 1 second
signal mycount: std_logic_vector(27 downto 0):= X"0000000"; -- delay of the clock
signal sec_9: std_logic_vector(3 downto 0):= "0000"; --Step to return to 1 at the end of the cycles
begin
-- Process to adjust the frecuency to 1 second
CLK_PROCESS: process(i_clock) 
    begin
    if(rising_edge(i_clock)) then
    mycount <= mycount + 1;
    end if;
end process;

clock_1s <= mycount(26); -- Assign the value of every second on the clock_1s signal
    number_process: process(clock_1s)
    begin
    if(rising_edge(clock_1s)) then
    if(pause = '0') then 
    case(sec_9) is 
        when "0000" => 
        number_temp <= "0001";
        sec_9 <= sec_9 + 1;
        when "0001" => 
        number_temp <= "0110";
        sec_9 <= sec_9 + 1;
        when "0010" => 
        number_temp <= "0010";
        sec_9 <= sec_9 + 1;
        when "0011" => 
        number_temp <= "0111";
        sec_9 <= sec_9 + 1;
        when "0100" => 
        number_temp <= "1000";
        sec_9 <= sec_9 + 1;
        when "0101" => 
        number_temp <= "1001";
        sec_9 <= sec_9 + 1;
        when "0110" => 
        number_temp <= "0011";
        sec_9 <= sec_9 + 1;
        when "0111" => 
        number_temp <= "0101";
        sec_9 <= sec_9 + 1;
        when "1000" => 
        number_temp <= "0100";
        sec_9 <= sec_9 + 1;
        when "1001" => 
        number_temp <= "1001";
        sec_9 <= "0000";
        when others => 
        number_temp <= "0001"; 
        sec_9 <= "0000";
    end case;
    end if;
    end if; 
end process;
    number <= number_temp; -- Assign the number in loop to the output
end Behav_number_generator;
