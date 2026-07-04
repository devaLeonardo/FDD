library ieee;
use ieee.std_logic_1164.all;

entity dec_4221 is
    port(
        dec : in  std_logic_vector(3 downto 0);
        bcd : out std_logic_vector(3 downto 0)
    );
end dec_4221;

architecture comportamiento of dec_4221 is
begin

    process(dec)
    begin
        case dec is
            when "0000" => bcd <= "0000"; -- 0
            when "0001" => bcd <= "0001"; -- 1
            when "0010" => bcd <= "0100"; -- 2
            when "0011" => bcd <= "0101"; -- 3
            when "0100" => bcd <= "1000"; -- 4
            when "0101" => bcd <= "1001"; -- 5
            when "0110" => bcd <= "1100"; -- 6
            when "0111" => bcd <= "1101"; -- 7
            when "1000" => bcd <= "1110"; -- 8
            when "1001" => bcd <= "1111"; -- 9

            when others => bcd <= "0000";
        end case;
    end process;

end comportamiento;