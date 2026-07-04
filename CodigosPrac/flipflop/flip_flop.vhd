library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;
use ieee.std_logic_unsigned.all;

entity flis_flos is
port(
    S, R, CLOCK : in std_logic;
    Q, QBAR     : out std_logic
);
end flis_flos;

architecture flujo of flis_flos is
begin
    process(clock)
        variable temp: std_logic;
        begin
            if(clock'event and clock='1') then
                if(S='0' and R='0') then
                    temp:=temp;
                elsif(S='1' and R='1') then
                    temp:='0';
                elsif(S='0' and R='1') then
                    temp:='0';
                else
                    temp:='1';
                end if;
            end if;
        Q<=temp;
        QBAR<=not temp;
    end process;
end flujo;
