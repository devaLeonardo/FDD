library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity codificador is
    Port(
        Dec : in STD_LOGIC_VECTOR (9 downto 0);
        BCD : out STD_LOGIC_VECTOR (3 downto 0)
    );
end codificador

architecture flujo of codificador is
signal aux STD_LOGIC_VECTOR (3 downto 0);
    begin
		PROCESS(Dec)
		begin
			CASE Dec IS
			WHEN "000000000" => aux <= "0000";
			WHEN "000000001" => aux <= "0001";
			WHEN "000000010" => aux <= "0010";
			WHEN "000000100" => aux <= "0011";
			WHEN "000001000" => aux <= "0100";
			WHEN "000010000" => aux <= "0101";
			WHEN "000100000" => aux <= "0110";
			WHEN "001000000" => aux <= "0111";
			WHEN "010000000" => aux <= "1000";
			WHEN "100000000" => aux <= "1001";
			WHEN OTHERS => aux <= "0000";
		end CASE;
	end PROCESS;
        BCD <= aux;
   end flujo;
