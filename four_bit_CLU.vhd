-- 4 bit central look-ahead unit
library ieee;
use ieee.std_logic_1164.all;

entity four_bit_CLU is
	port(
	P:	in std_logic_vector (3 downto 0);
	G:	in std_logic_vector (3 downto 0);
	GP:	out std_logic;
	GG:	out std_logic
	    );
	end four_bit_CLU;
architecture structure of four_bit_CLU is
begin
	GP	<= P(3) and P(2) and P(1) and P(0);
	GG	<= G(3) or (P(3) and G(2)) or (P(3) and P(2) and G(1)) or (P(3) and P(2) and P(1) and G(0));
end structure;
