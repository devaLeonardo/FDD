library ieee;
use ieee.std_logic_1164.all;

entity display_letras is
    port(
        E : in std_logic_vector(2 downto 0);
        S : out std_logic_vector(6 downto 0)
    );
end display_letras;

architecture Logica of display_letras is
begin

    process(E)
    begin

        case E is

            -- A
            when "000" => S <= "0001000";

            -- b
            when "001" => S <= "1100000";

            -- C
            when "010" => S <= "0110001";

            -- d
            when "011" => S <= "1000010";

            -- E
            when "100" => S <= "0110000";

            -- F
            when "101" => S <= "0111000";

            when others => S <= "1111111";

        end case;

    end process;

end Logica;