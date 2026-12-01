----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.12.2026 13:23:45
-- Design Name: 
-- Module Name: clkj - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.STD_LOGIC_ARITH.ALL; 
use IEEE.STD_LOGIC_UNSIGNED.ALL; 
 
entity clkj is 
    Port (CLOCK : in  STD_LOGIC; 
          myclk : out  STD_LOGIC); 
end clkj; 
 
 
architecture Behavioral of clkj is --X denotes that the vector is in hexadecimal format 
signal mycount:std_logic_vector(27 downto 0):=X"0000000"; 
 
begin 
 
myclk_GENERATION:process(CLOCK) 
begin 
if (rising_edge(CLOCK)) then 
mycount<=mycount+1; 
end if; 
end process; 
 
myclk<=mycount(26); 
 
end Behavioral; 