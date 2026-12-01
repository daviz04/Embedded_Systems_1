----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 01.12.2026 12:50:33
-- Design Name: 
-- Module Name: Shift_Register - Behavioral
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

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Shift_Register is
    Port ( CLOCK, SI : in STD_LOGIC;
           PO    : out STD_LOGIC_VECTOR (7 downto 0));
end Shift_Register;

architecture Behav_Shift of Shift_Register is
signal myclk: std_logic;
signal mycount: std_logic_vector (27 downto 0) := "0000000" ;
signal temp: std_logic_vector (7 downto 0) := "00";

begin   
    process (CLOCK)
        BEGIN
            if(rising_edge(CLOCK)) then
            mycount <= mycount + 1;
            end if;
    end process;


end Behav_Shift;