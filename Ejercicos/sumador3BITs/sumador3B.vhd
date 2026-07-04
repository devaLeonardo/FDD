library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sumador_3bits is
    Port (
        A    : in  STD_LOGIC_VECTOR(2 downto 0);
        B    : in  STD_LOGIC_VECTOR(2 downto 0);
        Sum  : out STD_LOGIC_VECTOR(2 downto 0);
        Cout : out STD_LOGIC
    );
end sumador_3bits;

architecture Logica of sumador_3bits is
    signal C1, C2 : STD_LOGIC;
begin

    -- Bit 0
    Sum(0) <= A(0) XOR B(0);
    C1 <= A(0) AND B(0);

    -- Bit 1
    Sum(1) <= A(1) XOR B(1) XOR C1;
    C2 <= (A(1) AND B(1)) OR (C1 AND (A(1) XOR B(1)));

    -- Bit 2
    Sum(2) <= A(2) XOR B(2) XOR C2;
    Cout <= (A(2) AND B(2)) OR (C2 AND (A(2) XOR B(2)));

end Logica;