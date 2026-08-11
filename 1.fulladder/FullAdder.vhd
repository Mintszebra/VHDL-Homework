library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity FullAdder is port(
    A0,A1,A2,A3: in  std_logic;
    B0,B1,B2,B3:in  std_logic;
     m:in std_logic;
    cout: out   std_logic;
    s0,s1,s2,s3: out  std_logic
);
end ;



architecture Boolean  of FullAdder is
signal c1,c2,c3: std_logic;
signal NB0,NB1,NB2,NB3: std_logic;

begin
	  
     NB0<=B0 xor m;
     NB1<=B1 xor m;
     NB2<=B2 xor m;
     NB3<=B3 xor m;

    s0<= (A0 xor NB0)xor m ;
    c1<= (A0 and NB0) or (m and(A0 xor NB0));

    s1<= (A1 xor NB1)xor c1 ;
    c2<= (A1 and NB1) or (c1 and(A1 xor NB1));

    s2<= (A2 xor NB2)xor c2 ;
    c3<= (A2 and NB2) or (c2 and(A2 xor NB2));

    s3<= (A3 xor NB3)xor c3 ;
    cout<= (A3 and NB3) or (c3 and(A3 xor NB3));

end Boolean;