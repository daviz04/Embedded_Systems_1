----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 15:09:14
-- Design Name: 
-- Module Name: Logic_Circuit - Behavioral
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

entity Logic_Circuit is
  Port (A, B: in std_logic;
        E, F, G, H: out std_logic);
end Logic_Circuit;

architecture Behav_Logic_Circuit of Logic_Circuit is
    
begin
    E <= A or B;
    F <= A and B;
    G <= not B;
    H <= A xor B;
end Behav_Logic_Circuit;
