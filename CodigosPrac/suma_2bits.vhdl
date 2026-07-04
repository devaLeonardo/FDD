library ieee;
use ieee.std_logic_1164.all;
entity add is
    port(
        a,b: in std_logic_vector(1 downto 0);
        sum: out std_logic_vector(1 downto 0);
        Cout: out std_logic
    );
end add;

architecture logica of add is
    begin
        sum(0) <= a(0) xor b(0);
        sum(1) <= (a(1) xor b(1)) xor (a(0) and b(0));
        Cout <= (a(1) and b(1)) or ((a(0) and b(0)) and (a(1) xor b(1)));
    end logica;