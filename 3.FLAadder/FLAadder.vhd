library ieee;
use ieee.std_logic_1164.all;

entity FLAadder is port(

    A,B:in std_logic_vector(3 downto 0);
    cin:in std_logic;
    cout:out std_logic;
    sum:out std_logic_vector(3 downto 0)
);
end FLAadder;


architecture behavior of FLAadder is 
begin
    process(A, B, Cin)
    
        variable cpn,cgn:std_logic_vector(0 to 3);
        variable C:std_logic_vector(0 to 4);
    
    begin
       C(0):=cin;
       
       for l in 0 to 3 loop
           cgn(l):=A(l) and B(l);
           cpn(l):=A(l) xor B(l);
       end loop ;
        

       for j in 0 to 3 loop
          C(j+1) := cgn(j) or (cpn(j) and C(j));
       end loop;
            
       for k in 0 to 3 loop
          sum(k) <= cpn(k) xor C(k);
       end loop;
       cout<=C(4);
    end process;
end behavior;

