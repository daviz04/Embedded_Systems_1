----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10.12.2026 15:15:55
-- Design Name: 
-- Module Name: Logic_Circuit_Sim - Behavioral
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

entity Logic_Circuit_Sim is
--  Port ( );
end Logic_Circuit_Sim;

architecture Behav_Sim of Logic_Circuit_Sim is
component Logic_Circuit
    port(A, B: in std_logic;
        E, F, G, H: out std_logic);
end component;

-- Inputs
signal TA: std_logic:= '0';
signal TB: std_logic:= '0';
-- Outputs
signal TE: std_logic:= '0';
signal TF: std_logic:= '0';
signal TG: std_logic:= '0';
signal TH: std_logic:= '0';
begin
    uut: Logic_Circuit PORT MAP(
                    A => TA,
                    B => TB,
                    E => TE,
                    F => TF,
                    G => TG,
                    H => TH);
    tbench: process
    begin
    -- Place the stimulus for every possible combination
    TA <= '0';
    TB <= '0';
    wait for 200ns;
    TA <= '0';
    TB <= '1';
    wait for 200ns;
    TA <= '1';
    TB <= '0';
    wait for 200ns;
    TA <= '1';
    TB <= '1';
    
    wait;   
end process;
end Behav_Sim;
