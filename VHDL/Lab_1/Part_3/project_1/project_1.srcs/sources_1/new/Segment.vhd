----------------------------------------------------------------------------------
-- Module Name:    Segment - Behav_Segment
-- Project Name:   EMBS_ME701 Mini Project 2 - Lab 1 Part 3
-- Target Device:  Real Digital Boolean Board (xc7s50csga324-1)
-- Description:    4-bit binary (0-9) to active-LOW 7-segment display decoder
--                 with active-HIGH push-button digit selection (DSI -> DSO).
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Entity declaration defining the external I/O interface
entity Segment is
-- X: 4-bit binary input (SW3..SW0); DSI: Digit Select Inputs (Buttons)
-- DSI: Digit Select Inputs (Buttons)
    Port ( X, DSI : in STD_LOGIC_VECTOR(3 DOWNTO 0);
           DSO: out STD_LOGIC_VECTOR(3 DOWNTO 0); -- Active-LOW Digit Selection Outputs (7-segment display anodes)
           Y : out STD_LOGIC_VECTOR (6 DOWNTO 0)); -- Active-LOW 7-segment cathodes: Y(6)=a down to Y(0)=g
end Segment;

architecture Behav_Segment of Segment is
begin
-- Concurrent assignment: invert active-HIGH button inputs (DSI)
-- to drive active-LOW common-anode enable pins (DSO).
    DSO <= not DSI;
    
-- Combinational process: maps 4-bit binary input X to active-LOW 7-segment pattern Y.
-- Sensitivity list includes X so Y updates immediately whenever a switch changes.
    proc_behav_segment: process(X)
    begin
-- Output bit order: "abcdefg" ('0' = segment ON, '1' = segment OFF)
        if(X = "0000") then
        Y <= "0000001"; -- Display 0
        
        elsif(X = "0001") then
        Y <= "1001111"; -- Display 1
        
        elsif(X = "0010") then
        Y <= "0010010"; -- Display 2
        
        elsif(X = "0011") then
        Y <= "0000110"; -- Display 3
        
        elsif(X = "0100") then
        Y <= "1001100"; -- Display 4
        
        elsif(X = "0101") then
        Y <= "0100100"; -- Display 5
        
        elsif(X = "0110") then
        Y <= "1100000"; --Display 6
        
        elsif(X = "0111") then
        Y <= "0001111"; -- Display 7
        
        elsif(X = "1000") then
        Y <= "0000000"; --Display 8
        
        elsif(X = "1001") then
        Y <= "0000100"; -- Display 9
        
        else
        -- Catch-all branch for inputs 1010-1111 and non 0/1 states.
        Y <= "1111111";
        
        end if;
    end process;
end Behav_Segment;
