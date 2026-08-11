library ieee;
use ieee.std_logic_1164.all;


entity HW3 is port(
	
	IN1:in std_logic;
	IN2:in std_logic;
	A:in std_logic;
	B:in std_logic;
	clock:in std_logic;
	cout:out std_logic
);
end HW3;

architecture act of HW3 is
	signal check:std_logic;		---check 1 or 0
	signal QBar:std_logic;	---QBar

	signal multplex:std_logic;
	component DFlipFlop is port 
   (
        D,clock  : in  std_logic;
        Q,Qbar : out std_logic
    );
	end component;
		
	begin
	
		check <=A and B;
		multplex <= (IN1 and not(check)) or (IN2 and check);
		outcome:DFlipFlop port map(multplex,clock,cout,QBar);
		
end act;