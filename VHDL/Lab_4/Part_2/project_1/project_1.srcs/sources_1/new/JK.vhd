----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 19:47:14
-- Design Name: 
-- Module Name: JK - Behav_JK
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity JK is
  Port (J, K, CLK, ARES: in std_logic;
        Q, nQ: out std_logic);
end JK;

architecture Behav_JK of JK is
signal temp: std_logic := '0';
begin

    process (CLK)
begin
if ARES='1' then
temp <= '0';
elsif (rising_edge(CLK)) then
if (J='0' and K='1') then
temp <= '0';
elsif (J='1' and K='0') then
temp <= '1';
elsif (J='1' and K='1') then
temp <= not (temp);
end if;
end if;
end process;
Q <= temp;
nQ<= not(temp);

end Behav_JK;
