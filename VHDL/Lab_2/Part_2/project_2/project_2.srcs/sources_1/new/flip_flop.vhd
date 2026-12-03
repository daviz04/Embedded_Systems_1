----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.12.2026 14:14:17
-- Design Name: 
-- Module Name: flip_flop - Behavioral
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

entity flip_flop is
 Port ( CLOCK, D : in  STD_LOGIC; 
         Q, nQ, myclk : out  STD_LOGIC); 
end flip_flop; 
 
 
architecture Behavioral of flip_flop is --X denotes that the vector is in hexadecimal format 
signal mycount:std_logic_vector(27 downto 0):=X"0000000"; 
signal myclk_sig : std_logic;
begin 
 
myclk_GENERATION:process(CLOCK) 
begin 
if (rising_edge(CLOCK)) then 
mycount<=mycount + 1; 
end if; 
end process; 
 
myclk_sig<=mycount(26); 
myclk <= myclk_sig;
DFF_PROCESS: process(myclk_sig)
    begin
        if (rising_edge(myclk_sig)) then
            Q <= D;          
            nQ <= not(D);    
        end if;
    end process;

end Behavioral;
