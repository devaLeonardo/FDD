library ieee;
USE ieee.std_logic_1164.all;

entity compuertas is
    port(a,b,c,d,e: in std_logic;
        F1,F2,F3,F4,F5,F6: out std_logic
    );
    end compuertas;

architecture logicas of compuertas is
    begin
        F1 <= a and b and c and d and e;
        F2 <= a or b or c or d or e;
        F3 <= a xor b xor c xor d xor e;
        F4 <= NOT(a and b and c and d and e);
        F5 <= NOT(a or b or c or d or e);
        F6 <= NOT(a xor b xor c xor d xor e);
    end logicas;
