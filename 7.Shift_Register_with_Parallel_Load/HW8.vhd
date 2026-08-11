library ieee;
use ieee.std_logic_1164.all;

entity HW8 is port(
	
	parallel:in std_logic_vector(3 downto 0);
	clk:in std_logic;
	serial,load:in std_logic;
	Qout:out std_logic_vector(3 downto 0)

);end HW8;

architecture behave of HW8 is 
component andor is port(
	L_in1,L_in2:in std_logic;
	R_in1,R_in2:in std_logic;
	output:out std_logic
);end component;

component DFlipFlop is
    port (
        D,clock  : in  std_logic;
        Q : out std_logic
    );
end component;

signal comout:std_logic_vector(3 downto 0);
signal Qin:std_logic_vector(4 downto 0);
begin
	Qin(0)<=serial;
	
	andorgenerate: for i in 0 to 3 generate
		AnDORR:andor port map(Qin(i),not(load),load,parallel(i),comout(i));
		DFF:DFlipFlop port map(comout(i),clk,Qin(i+1));
	end generate;
	Qout(0)<=Qin(1);
	Qout(1)<=Qin(2);
	Qout(2)<=Qin(3);
	Qout(3)<=Qin(4);
end behave;