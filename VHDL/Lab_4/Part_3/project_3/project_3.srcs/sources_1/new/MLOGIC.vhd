----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 14.12.2026 20:45:24
-- Design Name: 
-- Module Name: MLOGIC - Behavioral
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

entity MLOGIC is
  Port (A, B, C: in std_logic; -- Declare 3 1-bit inputs
        Z: out std_logic_vector(1 downto 0)); -- 1 2-bits output
end MLOGIC;

architecture Behav_MLOGIC of MLOGIC is

begin
Z(0) <= A and B and C; -- Select Z[0]
Z(1) <= A or B or C; -- Select Z[1]

end Behav_MLOGIC;
