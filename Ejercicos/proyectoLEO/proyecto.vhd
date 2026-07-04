library ieee;
use ieee.std_logic_1164.all;

entity sumador_restador is
    port(
        A        : in  std_logic_vector(1 downto 0);
        B        : in  std_logic_vector(1 downto 0);
        SEL      : in  std_logic;

        DEC      : out std_logic_vector(6 downto 0);
        NEGATIVO : out std_logic
    );
end sumador_restador;

architecture compuertas of sumador_restador is

    signal M2, M1, M0 : std_logic;

    signal A1,A0 : std_logic;
    signal B1,B0 : std_logic;

begin

    A1 <= A(1);
    A0 <= A(0);

    B1 <= B(1);
    B0 <= B(0);

    -- NEGATIVO

    NEGATIVO <= SEL and
               (
                 ((not A1) and B1) or
                 ((A1 xnor B1) and (not A0) and B0)
               );

    -- MAGNITUD BIT 2
    -- SUMA: 0..6
    -- RESTA: siempre 0

    M2 <= (A1 and B1) or
          ((A1 xor B1) and (A0 and B0))
          when SEL='0'
          else '0';

    -- MAGNITUD BIT 1

    with SEL select
    M1 <=

    -- SUMA
    ((A1 xor B1) xor (A0 and B0))
    when '0',

    -- RESTA (valor absoluto)
    (
      ((not A1) and B1) or
      (A1 and (not B1))
    )
    when others;

    -- MAGNITUD BIT 0
    with SEL select
    M0 <=

    -- SUMA
    (A0 xor B0)
    when '0',

    -- RESTA (valor absoluto)
    (
      (A0 xor B0)
    )
    when others;

    -- DECODIFICADOR 3 A 7

    DEC(0) <= (not M2) and (not M1) and (not M0); -- 0

    DEC(1) <= (not M2) and (not M1) and M0;       -- 1

    DEC(2) <= (not M2) and M1 and (not M0);       -- 2

    DEC(3) <= (not M2) and M1 and M0;             -- 3

    DEC(4) <= M2 and (not M1) and (not M0);       -- 4

    DEC(5) <= M2 and (not M1) and M0;             -- 5

    DEC(6) <= M2 and M1 and (not M0);             -- 6

end compuertas;