Library IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.std_logic_unsigned.all;

Entity divisor_1hz is
port (
    clock : in std_logic;
    reset : in std_logic;
    q     : out std_logic
);
end divisor_1hz;

architecture arq of divisor_1hz is

    signal temp : std_logic := '0';

begin

    process(clock, reset)
        variable count : std_logic_vector(24 downto 0);
    begin

        if reset = '1' then
            count := (others => '0');
            temp <= '0';

        elsif clock'event and clock = '1' then

            if count = x"CDFE5F" then   -- 13.499.999
                count := (others => '0');
                temp <= not temp;
            else
                count := count + 1;
            end if;

        end if;

    end process;

    q <= temp;

end arq;