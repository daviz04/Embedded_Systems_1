----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 13:59:41
-- Design Name: 
-- Module Name: Components_Final - Behavioral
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

entity Components_Final is
    Port ( Fin : in STD_LOGIC;
           Hold : in STD_LOGIC;
           DSI : in STD_LOGIC_VECTOR(3 downto 0);
           DSO : out STD_LOGIC_VECTOR(3 downto 0);
           display : out STD_LOGIC_VECTOR(6 downto 0));
end Components_Final;

architecture Behav_Components_Final of Components_Final is
-- Signal to use as the output in the number_generator_circuit component
signal number: std_logic_vector(3 downto 0):= "0000";

-- Component of the segment that converts a 4-bit input into a 7-bit output
component Segment 
    port( X, DSI : in STD_LOGIC_VECTOR(3 DOWNTO 0);
      DSO: out STD_LOGIC_VECTOR(3 DOWNTO 0);
      Y : out STD_LOGIC_VECTOR (6 DOWNTO 0));
end component;

-- Component of the Number generator 
component number_generator_circuit
    port(i_clock : in STD_LOGIC;
         pause : in STD_LOGIC;
         number : out STD_LOGIC_VECTOR(3 downto 0));
end component;
begin
    SEG: segment port map(number, DSI, DSO, display);
    NG: number_generator_circuit port map(Fin, hold, number);
end Behav_Components_Final;
