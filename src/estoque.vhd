library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity estoque is
    Port (
        clk         : in  STD_LOGIC;
        reset       : in  STD_LOGIC;
        I_Mode      : in  STD_LOGIC;
        I_CanNumber : in  STD_LOGIC_VECTOR(3 downto 0);
        compra      : in  STD_LOGIC;
        O_Number    : out STD_LOGIC_VECTOR(3 downto 0)
    );
end estoque;

architecture contador15 of estoque is

signal estoque_reg : STD_LOGIC_VECTOR(3 downto 0);

begin

process(clk, reset)
begin

    if reset = '1' then

        estoque_reg <= "0000";

    elsif rising_edge(clk) then

        if I_Mode = '1' then

            if (estoque_reg + I_CanNumber) > "1111" then
                estoque_reg <= "1111";
            else
                estoque_reg <= estoque_reg + I_CanNumber;
            end if;

        elsif compra = '1' then

            if estoque_reg > "0000" then
                estoque_reg <= estoque_reg - "0001";
            end if;

        end if;

    end if;

end process;

O_Number <= estoque_reg;

end contador15;