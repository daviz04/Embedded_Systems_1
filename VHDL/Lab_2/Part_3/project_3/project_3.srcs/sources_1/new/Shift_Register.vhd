----------------------------------------------------------------------------------
-- Module Name:    Shift_Register - Behav_Shift
-- Project Name:   EMBS_ME701 Mini Project 2 - Lab 2 Part 3
-- Target Device:  Real Digital Boolean Board (xc7s50csga324-1)
-- Description:    8-bit Serial-In Parallel-Out (SIPO) shift register clocked by
--                 a low-frequency signal derived from the 100 MHz master clock.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Entity declaration defining the external I/O ports
entity Shift_Register is
    Port ( CLOCK, SI : in  STD_LOGIC;                    -- CLOCK: 100 MHz board clock, SI: Serial Input (push button)
           PO        : out STD_LOGIC_VECTOR (7 downto 0); -- 8-bit Parallel Output wired to LEDs
           myclk     : out STD_LOGIC);                    -- Slow clock output wired to a dedicated LED
end Shift_Register;

architecture Behav_Shift of Shift_Register is
    -- 28-bit counter initialized to 0 for clock division
    signal mycount    : std_logic_vector(27 downto 0) := X"0000000";
    -- Internal low-frequency clock signal
    signal myclk_next : std_logic;
    -- Internal 8-bit register initialized to 00H on power-up
    signal temp       : std_logic_vector(7 downto 0) := "00000000";
begin

    -- Clock divider process: increments mycount on every rising edge of CLOCK
    CLK_PROCESS: process(CLOCK)
    begin
        if (rising_edge(CLOCK)) then
            mycount <= mycount + 1;
        end if;
    end process;

    -- Select bit 26 (~0.745 Hz) as the slow clock and send it to the myclk LED
    myclk_next <= mycount(26);
    myclk <= myclk_next;

    -- Shift register process: samples SI into the LSB on each rising edge of myclk_next
    CONV_PROCESS: process(myclk_next)
    begin
        if (rising_edge(myclk_next)) then
            -- Shift bits 6 down to 0 one position left and place SI at bit 0.
            -- Bit 7 (MSB) is omitted from the slice, so it is discarded automatically.
            temp <= temp(6 downto 0) & SI;
        end if;
    end process;

    -- Assign the internal register value to the 8-bit parallel output port
    PO <= temp;

end Behav_Shift;