library ieee;
use ieee.std_logic_1164.all;

entity tb_thirtytwo_bit_comparator is
	end tb_thirtytwo_bit_comparator;

architecture behavior of tb_thirtytwo_bit_comparator is
	component thirtytwo_bit_comparator
		port(
		A:	in std_logic_vector (31 downto 0);
		B:	in std_logic_vector (31 downto 0);
		A_gt_B:	out std_logic;
		A_e_B:	out std_logic;
		A_lt_B:	out std_logic
		    );
	end component;

	signal a,b:			std_logic_vector (31 downto 0);
	signal a_gt_b,a_e_b,a_lt_b:	std_logic;

begin
	dut: thirtytwo_bit_comparator
	port map(
	A	=> a,
	B	=> b,
	A_gt_B	=> a_gt_b,
	A_e_B	=> a_e_b,
	A_lt_B	=> a_lt_b
		);

	com_proc: process
	begin
	-- test the function of MSB comparator
		-- A>B
		a <= x"F0000000"; b <= x"EFFFFFFF";
		wait for 10 ns;
		assert (a_gt_b = '1') report "GT failed!" severity error;
		assert (a_e_b = '0') report "EQ failed!" severity error;
		assert (a_lt_b = '0') report "LT failed!" severity error;
		-- A<B
		a <= x"EFFFFFFF"; b <= x"F0000000";
		wait for 10 ns;
		assert (a_lt_b = '1') report "LT failed" severity error;

	-- test the function of 2nd MSB comparator
		-- A>B
		a <= x"0F000000"; b <= x"0EFFFFFF";
		wait for 10 ns;
		assert (a_gt_b = '1') report "GT failed!" severity error;
		-- A<B
		a <= x"0EFFFFFF"; b <= x"0F000000";
		wait for 10 ns;
		assert (a_lt_b = '1') report "LT failed" severity error;

	-- test the function of 2nd CLU
		-- A>B
		a <= x"ABCDF000"; b <= x"ABCDEFFF";
		wait for 10 ns;
		-- A<B
		a <= x"ABCDEFFF"; b <= x"ABCDF000";
		wait for 10 ns;

	-- test the final LSB delay
		-- A>B
		a <= x"00000001"; b <= x"00000000";
		wait for 10 ns;
		-- A<B
		a <= x"00000000"; b <= x"00000001";
		wait for 10 ns;
	
	-- test the propagation funtion
		a <= x"ABCDEF01"; b <= x"ABCDEF01";
		wait for 10 ns;
		
		wait;
	end process;
end behavior;
