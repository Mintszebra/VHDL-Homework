library ieee;
use ieee.std_logic_1164.all;

entity HW9 is port(
    A,B,C,D,E:in std_logic;
    Y:out std_logic_vector(2 downto 0)

);end HW9;
architecture behave of HW9 is
signal temp:std_logic;

function xorX3 (F1,F2,F3,F4:std_logic) return std_logic is
begin
    return (F1 xor F2) xor (F3 xor F4);
end xorX3;
begin
    temp<=xorX3(A,B,C,D);
    Y(2)<=E xor temp;
    Y(1)<=E xor temp;
    Y(0)<=E xor temp;
end behave;