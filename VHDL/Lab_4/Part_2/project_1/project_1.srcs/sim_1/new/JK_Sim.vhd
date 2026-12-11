----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.12.2026 20:11:59
-- Design Name: 
-- Module Name: JK_Sim - Behav_JK_Sim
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

entity JK_Sim is
end JK_Sim;

architecture Behav_JK_Sim of JK_Sim is
component JK
port(J, K, CLK, ARES: in std_logic;
        Q, nQ: out std_logic);
end component;

--Declare signals for input
signal TJ, TK, TCLK, TARES: std_logic:= '0';
--Declare signal for output
signal TQ, TnQ: std_logic;

begin

    -- Instansiate the Device under Test
    uut: JK port map(TJ, TK, TCLK, TARES, TQ, TnQ);
    -- Generate the clock
    TCLK <= not TCLK after 50ns;
    
    tbenchy:process
    begin
        -- Stimulus with TARES = 0
    TJ <= '0';
    TK <= '0';
    TARES <= '0';
    wait for 100ns;
    TJ <= '0';
    TK <= '1';
    TARES <= '0';
    wait for 100ns;
    TJ <= '1';
    TK <= '0';
    TARES <= '0';
    wait for 100ns;
    TJ <= '1';
    TK <= '1';
    TARES <= '0';
    wait for 100ns;
            -- Stimulus with TARES = 1
    TJ <= '0';
    TK <= '0';
    TARES <= '1';
    wait for 100ns;
    TJ <= '0';
    TK <= '1';
    TARES <= '1';
    wait for 100ns;
    TJ <= '1';
    TK <= '0';
    TARES <= '1';
    wait for 100ns;
    TJ <= '1';
    TK <= '1';
    TARES <= '1';
    wait for 100ns;
    
    wait;
    end process;
        
end Behav_JK_Sim;
