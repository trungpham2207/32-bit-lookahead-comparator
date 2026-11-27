library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity thirtytwo_bit_comparator is
	port(
	A:	in std_logic_vector (31 downto 0);
	B: 	in std_logic_vector (31 downto 0);
	A_gt_B:	out std_logic;
	A_e_B:	out std_logic;
	A_lt_B:	out std_logic
	    );
end thirtytwo_bit_comparator;

architecture structure of thirtytwo_bit_comparator is
	-- using 4-bit comparator
	component four_bit_comparator
		port(
		A:	in std_logic_vector (3 downto 0);
		B:	in std_logic_vector (3 downto 0);
		P_l:	out std_logic;
		G_l:	out std_logic
		    );
	end component;

	-- using 4-bit Central Look-ahead Unit
	component four_bit_CLU
		port (
		P:	in std_logic_vector (3 downto 0);
		G:	in std_logic_vector (3 downto 0);
		GP:	out std_logic;
		GG:	out std_logic
		     );
	end component;
	signal p,g:	std_logic_vector (7 downto 0);
	signal gp,gg:	std_logic_vector (1 downto 0);
	signal tp,tg:	std_logic;

begin
	gen_comp: for i in 0 to 7 generate
		blk: four_bit_comparator port map(
		A 	=> A(4*i+3 downto 4*i),
		B 	=> B(4*i+3 downto 4*i),
		P_l	=> p(i),
		G_l	=> g(i)
	);
	end generate;

	gen_CLU: for i in 0 to 1 generate
		CLU: four_bit_CLU port map(
		P	=> p(4*i+3 downto 4*i),
		G	=> g(4*i+3 downto 4*i),
		GP	=> gp(i),
		GG	=> gg(i)
	);
	end generate;

	top_CLU: four_bit_CLU port map(
		P	=> "11" & gp(1) & gp(0),
		G	=> "00" & gg(1) & gg(0),
		GP	=> tp,
		GG	=> tg
	);
	
	-- total comparison result
	A_gt_B	<= tg;
	A_e_B	<= tp;
	A_lt_B	<= tp nor tg;

end structure;
