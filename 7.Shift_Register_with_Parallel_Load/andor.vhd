library ieee;
use ieee.std_logic_1164.all;

entity andor is port(
	L_in1,L_in2:in std_logic;
	R_in1,R_in2:in std_logic;
	output:out std_logic
);end andor;

architecture behave of andor is 
begin
	output<=((L_in1 and L_in2) or (R_in1 and R_in2));
end behave;