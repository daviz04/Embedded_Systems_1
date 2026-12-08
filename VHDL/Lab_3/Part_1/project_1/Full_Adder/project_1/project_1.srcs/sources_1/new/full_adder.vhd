----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.12.2026 12:15:07
-- Design Name: 
-- Module Name: full_adder - Behavioral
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

entity full_adder is
    Port ( A1, B1 : in STD_LOGIC;
           Sum, Co : out STD_LOGIC);
end full_adder;

architecture Behav_Full_Adder of full_adder is
component half_adder
    Port(
     A, B : in STD_LOGIC;
     Sum, Cout : out STD_LOGIC
    );
end component;

signal Sum1: std_logic;
signal Cout1: std_logic;
signal Cout2: std_logic;
begin
-- First half adder
    HA1: half_adder
        port map (
            A    => A1,
            B    => Cin1,
            Sum  => Sum1,
            Cout => Cout1
        );

    -- Second half adder
    HA2: half_adder
        port map (
            A    => Sum1,
            B    => B1,
            Sum  => Sum,
            Cout => Cout2
        );

    -- Compuerta OR para el acarreo de salida final
    Co <= Cout1 or Cout2;
   
end Behav_Full_Adder;
