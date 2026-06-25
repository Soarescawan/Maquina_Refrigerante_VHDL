library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity contador is
    Port (
        clk      : in  STD_LOGIC;
        reset    : in  STD_LOGIC;
        I_ticket : in  STD_LOGIC;
        ticket   : out STD_LOGIC;
        O_Value  : out STD_LOGIC_VECTOR(2 downto 0)
    );
end contador;

architecture comportamento of contador is

    signal cont : integer range 0 to 5 := 0;

begin

    process(clk, reset)
    begin

        if reset = '1' then
            cont <= 0;

        elsif rising_edge(clk) then

            if I_ticket = '1' then

                if cont < 5 then
                    cont <= cont + 1;
                end if;

            else
                cont <= 0;
            end if;

        end if;

    end process;

    ticket <= '1' when cont = 5 else '0';

    O_Value <= std_logic_vector(to_unsigned(cont,3));

end comportamento;