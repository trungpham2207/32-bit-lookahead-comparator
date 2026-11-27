library ieee;
use ieee.std_logic_1164.all;

entity four_bit_comparator is
	port(
	A:	in std_logic_vector (3 downto 0);
	B:	in std_logic_vector (3 downto 0);
	P_l:	out std_logic;
	G_l:	out std_logic
	    );
end four_bit_comparator;

architecture structure of four_bit_comparator is
	signal e:	std_logic_vector (3 downto 0);
	signal g:	std_logic_vector (3 downto 0);
	
begin
-- for comparator between two bits
	g 	<= A and not(B);
	e	<= (A and not(B)) nor (not(A) and B);
	P_l	<= e(3) and e(2) and e(1) and e(0);
	G_l	<= g(3) or (e(3) and g(2)) or (e(3) and e(2) and g(1)) or (e(3) and e(2) and e(1) and g(0));
end structure;
