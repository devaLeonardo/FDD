library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity full_subs is
    Port (
        A    : in  STD_LOGIC_VECTOR (3 downto 0); -- Minuendo
        B    : in  STD_LOGIC_VECTOR (3 downto 0); -- Sustraendo
        Bin  : in  STD_LOGIC;                     
        Diff : out STD_LOGIC_VECTOR (3 downto 0); 
        Bout : out STD_LOGIC                     
    );
end full_subs;

architecture flujo of full_subs is
    signal b_int : STD_LOGIC_VECTOR (2 downto 0);
begin

    Diff(0)  <= A(0) xor B(0) xor Bin;
    b_int(0) <= (not A(0) and B(0)) or (not(A(0) xor B(0)) and Bin);

    Diff(1)  <= A(1) xor B(1) xor b_int(0);
    b_int(1) <= (not A(1) and B(1)) or (not(A(1) xor B(1)) and b_int(0));

    Diff(2)  <= A(2) xor B(2) xor b_int(1);
    b_int(2) <= (not A(2) and B(2)) or (not(A(2) xor B(2)) and b_int(1));

    Diff(3)  <= A(3) xor B(3) xor b_int(2);
    Bout     <= (not A(3) and B(3)) or (not(A(3) xor B(3)) and b_int(2));

end flujo;