-- Lab 4 Part 3: MLOGIC combinational logic circuit
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity MLOGIC is
    Port ( A, B, C : in  std_logic;                    -- Three 1-bit inputs
           Z       : out std_logic_vector(1 downto 0)); -- One 2-bit output vector
end MLOGIC;

architecture Behav_MLOGIC of MLOGIC is
begin
    -- Concurrent logic assignments for both output bits
    Z(0) <= A and B and C; -- 3-input AND on Z(0)
    Z(1) <= A or B or C;   -- 3-input OR on Z(1)
end Behav_MLOGIC;