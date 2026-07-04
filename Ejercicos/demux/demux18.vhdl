library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity demux1a8 is
    Port (
        D : in STD_LOGIC;
        S : in STD_LOGIC_VECTOR(2 downto 0);
        Y : out STD_LOGIC_VECTOR(7 downto 0)
    );
end demux1a8;

architecture Behavioral of demux1a8 is
begin

    Y(0) <= D when S = "000" else '0';
    Y(1) <= D when S = "001" else '0';
    Y(2) <= D when S = "010" else '0';
    Y(3) <= D when S = "011" else '0';
    Y(4) <= D when S = "100" else '0';
    Y(5) <= D when S = "101" else '0';
    Y(6) <= D when S = "110" else '0';
    Y(7) <= D when S = "111" else '0';

end Behavioral;