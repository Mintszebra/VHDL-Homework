library ieee;
use ieee.std_logic_1164.all;

entity HW7 is port(
	intput:in std_logic;
	clk:in std_logic;
	Qout:out std_logic_vector(3 downto 0)

);end HW7;

architecture behave of HW7 is 
component DFlipFlop is
    port (
        D,clock  : in  std_logic;
        Q : out std_logic
    );
end component;
signal Q:std_logic_vector(3 downto 0);
begin
	Q(0)<=intput;

	DFFgenerate: for i in 0 to 2 generate
			DFF:DFlipFlop port map(Q(i),clk,Q(i+1));
	end generate;
	Qout(0)<=Q(0);	
	Qout(1)<=Q(1);
	Qout(2)<=Q(2);
	Qout(3)<=Q(3);
end behave;