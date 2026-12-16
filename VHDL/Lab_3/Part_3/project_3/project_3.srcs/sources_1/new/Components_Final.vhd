----------------------------------------------------------------------------------
-- Module Name:    Components_Final - Behav_Components_Final
-- Project Name:   EMBS_ME701 Mini Project 2 - Lab 3 Part 2
-- Target Device:  Real Digital Boolean Board (xc7s50csga324-1)
-- Description:    Top-level structural design connecting number_generator_circuit
--                 and the 7-segment decoder (Segment) via an internal 4-bit bus.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Top-level entity with external board connections
entity Components_Final is
    Port ( Fin     : in  STD_LOGIC;                    -- 100 MHz board clock
           Hold    : in  STD_LOGIC;                    -- Pause control input (active-HIGH)
           DSI     : in  STD_LOGIC_VECTOR(3 downto 0); -- Active-HIGH digit selection buttons
           DSO     : out STD_LOGIC_VECTOR(3 downto 0); -- Active-LOW 7-segment display anodes
           display : out STD_LOGIC_VECTOR(6 downto 0)); -- Active-LOW 7-segment cathodes (a to g)
end Components_Final;

architecture Behav_Components_Final of Components_Final is

    -- Internal 4-bit bus linking the generator output to the 7-segment decoder input
    signal number : std_logic_vector(3 downto 0) := "0000";

    -- Component declaration for the 4-bit binary to 7-segment decoder (Lab 1 Part 3)
    component Segment
        port ( X, DSI : in  STD_LOGIC_VECTOR(3 DOWNTO 0);
               DSO    : out STD_LOGIC_VECTOR(3 DOWNTO 0);
               Y      : out STD_LOGIC_VECTOR(6 DOWNTO 0));
    end component;

    -- Component declaration for the 10-step number generator
    component number_generator_circuit
        port ( i_clock : in  STD_LOGIC;
               pause   : in  STD_LOGIC;
               number  : out STD_LOGIC_VECTOR(3 downto 0));
    end component;

begin

    -- Instantiate the 7-segment decoder and feed it the internal number signal
    SEG: Segment port map (number, DSI, DSO, display);

    -- Instantiate the number generator and route its 4-bit output to number
    NG: number_generator_circuit port map (Fin, Hold, number);

end Behav_Components_Final;