library ieee;
use ieee.std_logic_1164.all;

entity seg7_mensaje is
    port(
        sel     : in  std_logic_vector(3 downto 0); -- selector de letra (0–9)
        display : out std_logic_vector(6 downto 0)  --  g f e d c b a
    );
end seg7_mensaje;

architecture behavior of seg7_mensaje is
begin

process(sel)
begin
    case sel is

        -- display(6 downto 0) =  g f e d c b a
        -- ÁNODO COMÚN:
        -- 0 = ENCENDIDO
        -- 1 = APAGADO

        when "0000" => display <= "1111001"; -- I  (b,c)

        when "0001" => display <= "0001100"; -- P  

        when "0010" => display <= "0101011"; -- n minúscula 

        when "0011" => display <= "0000110"; -- E

        when "0100" => display <= "0010010"; -- S

        when "0101" => display <= "1000110"; -- C

        when "0110" => display <= "1000000"; -- O

        when "0111" => display <= "0000110"; -- M ≈ como "E"

        when "1000" => display <= "0100100"; -- 2

        when "1001" => display <= "0000010"; -- 6

        when others => display <= "1111111"; -- apagado

    end case;
end process;

end behavior;