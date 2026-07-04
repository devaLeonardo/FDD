library ieee;
use ieee.std_logic_1164.all;

entity bin_to_bcd is
    port(
        bin    : in  std_logic_vector(3 downto 0);
        bcd    : out std_logic_vector(3 downto 0)
    );
end bin_to_bcd;

architecture comportamiento of bin_to_bcd is
begin
    process(bin)
    begin
        case bin is
            when "0000" => bcd <= "0000"; -- 0
            when "0001" => bcd <= "0001"; -- 1
            when "0010" => bcd <= "0010"; -- 2
            when "0011" => bcd <= "0011"; -- 3
            when "0100" => bcd <= "0100"; -- 4
            when "0101" => bcd <= "0101"; -- 5
            when "0110" => bcd <= "0110"; -- 6
            when "0111" => bcd <= "0111"; -- 7
            when "1000" => bcd <= "1000"; -- 8
            when "1001" => bcd <= "1001"; -- 9
            
            -- valores no válidos en BCD
            when others => bcd <= "0000";
        end case;
    end process;
end comportamiento;