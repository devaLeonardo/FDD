library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity neurona is
    Port (
        x1 : in STD_LOGIC;
        x2 : in STD_LOGIC;
        x3 : in STD_LOGIC;
        x4 : in STD_LOGIC;
        y  : out STD_LOGIC
    );
end neurona;

architecture Behavioral of neurona is
begin

    y <= (x1 and x2) or
         (x1 and x3) or
         (x1 and x4) or
         (x2 and x3) or
         (x2 and x4) or
         (x3 and x4);

end Behavioral;