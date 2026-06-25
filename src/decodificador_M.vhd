-- Cawan Soares e Joao lemes
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decodificador is
    port(
        x : in std_logic_vector(3 downto 0);
		  S : in std_logic_vector(2 downto 0);
        display7_2 : out std_logic_vector(6 downto 0);
        display7_1 : out std_logic_vector(6 downto 0);
        display7_0 : out std_logic_vector(6 downto 0)
    );
end decodificador;

architecture estrutural of decodificador is
begin

-- Unidade
with x select
display7_0 <=
    "1000000" when "0000", --0
    "1111001" when "0001", --1
    "0100100" when "0010", --2
    "0110000" when "0011", --3
    "0011001" when "0100", --4
    "0010010" when "0101", --5
    "0000010" when "0110", --6
    "1111000" when "0111", --7
    "0000000" when "1000", --8
    "0010000" when "1001", --9
    "1000000" when "1010", --10 → unidade = 0
    "1111001" when "1011", --11 → unidade = 1
    "0100100" when "1100", --12 → unidade = 2
    "0110000" when "1101", --13 → unidade = 3
    "0011001" when "1110", --14 → unidade = 4
    "0010010" when "1111", --15 → unidade = 5
    "1111111" when others;

-- Dezena
with x select
display7_1 <=
		   "1000000" when "0000", --0
			 "1111001" when "0001", --1
			 "0100100" when "0010", --2
			 "0110000" when "0011", --3
			 "0011001" when "0100", --4
			 "0010010" when "0101", --5
			 "1111111" when others;


with s select
display7_2 <= 
		   "1000000" when "000", --0
    "1111001" when "001", --1
    "0100100" when "010", --2
    "0110000" when "011", --3
    "0011001" when "100", --4
    "0010010" when "101", --5
    "1111111" when others;

end estrutural;