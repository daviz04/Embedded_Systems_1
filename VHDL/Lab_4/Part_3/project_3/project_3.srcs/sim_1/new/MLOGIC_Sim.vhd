----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.12.2026 21:03:59
-- Design Name: 
-- Module Name: MLOGIC_Sim - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MLOGIC_Sim is
end MLOGIC_Sim;

architecture Behav_MLOGIC_Sim of MLOGIC_Sim is
-- Declare the component of MLOGIC to testbench it
component MLOGIC
    port(A, B, C: in std_logic; 
         Z: out std_logic_vector(1 downto 0));
end component;

-- Declare the inputs and output to test them
signal TA, TB, TC: std_logic;
signal TZ: std_logic_vector(1 downto 0):= "00";        

begin
    -- Instansiate the Device under Test
    uut: MLOGIC port map(TA, TB, TC, TZ);
    
    tbenchy: process
    variable my_i: unsigned(2 downto 0):= "000"; -- my_i will set the numbers of the tesetbench inputs
    begin
    -- Start stimulus
    for i in 0 to 7 loop -- Declare the for loop for 8 iterations
    -- Make TA be the MSB makint it receive de my_i[2] value
        TA <= my_i(2);
        TB <= my_i(1);
        TC <= my_i(0);
        my_i := my_i + 1;
        wait for 200ns; -- wait for 200ns as the exercise asked
    end loop;
    wait;
    end process;

end Behav_MLOGIC_Sim;
