library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity HW6 is port(
    A,B:in std_logic_vector(2 downto 0);
    x:out std_logic_vector(5 downto 0)
);end HW6;

architecture behave of HW6 is
component FLAadder is port(

    A,B:in std_logic_vector(2 downto 0);
    cin:in std_logic;
    cout:out std_logic;
    sum:out std_logic_vector(2 downto 0)
);end component;

signal B0put,B1put,B2put:std_logic_vector(2 downto 0);
signal mid_out:std_logic_vector(3 downto 0);
begin

process(A,B)
variable count:integer:=0;
begin
    for i in 0 to 2 loop
       B0put(i)<=A(i) and B(0);
		 B1put(i)<=A(i) and B(1);
		 B2put(i)<=A(i) and B(2);
    end loop;
end process;
	 FA1:FLAadder port map("0"&B0put(2 downto 1),B1put(2 downto 0),'0',mid_out(3),mid_out(2 downto 0));
    FA2:FlAadder port map(B2put(2 downto 0),mid_out(3 downto 1),'0',x(5),x(4 downto 2));
    
	 x(0)<=B0put(0);
	 x(1)<=mid_out(0);
end behave;
	 
	 