library ieee;
use ieee.std_logic_1164.all;

entity DFlipFlop is
    port (
        D,clock  : in  std_logic;
        Q,Qbar : out std_logic
    );
end DFlipFlop;

architecture arc of DFlipFlop is

    signal tempQ, tempQbar : std_logic;

begin
    
    process (clock) is
    begin
    
        if (rising_edge(clock)) then
            tempQ   <= D;
            tempQbar <= not(tempQ);
        end if;
        
        Q <= tempQ;
        Qbar <= tempQbar;
    
    end process;
    
end arc;
