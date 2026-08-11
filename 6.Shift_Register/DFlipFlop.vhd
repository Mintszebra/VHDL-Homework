library ieee;
use ieee.std_logic_1164.all;

entity DFlipFlop is
    port (
        D,clock  : in  std_logic;
        Q : out std_logic
    );
end DFlipFlop;

architecture arc of DFlipFlop is
    signal tempQ : std_logic;
begin
    process (clock) is
    begin
        if (rising_edge(clock)) then
            tempQ   <= D;
        end if;
        Q <= tempQ;  
    end process;
end arc;
