library IEEE;
use ieee.std_logic_1164.all;
entity deco is
    port(
        e : in std_logic_vector(3 downto 0);
        display : out std_logic_vector(6 downto 0);
    );
    end deco;

architecture adeco of deco is
    begin
        pdeco : process(e)
    begin
        case e is                    --abcdefg
            when "0000" => display <= "0010010";--2
            when "0001" => display <= "0000001";--0
            when "0010" => display <= "0010010";--2
            when "0011" => display <= "0100100";--5
            when "0100" => display <= "0100000";--6
            when "0101" => display <= "0000110";--3
            when "0110" => display <= "0000001";--0
            when "0111" => display <= "0100100";--5
            when "1000" => display <= "0000010";--1
            when "1001" => display <= "0000010";--1
            when others => display <= "1111111";
            end case
        end process pdeco;
    end adeco;
