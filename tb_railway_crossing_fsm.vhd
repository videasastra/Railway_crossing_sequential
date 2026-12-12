library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_railway_crossing_fsm is
end tb_railway_crossing_fsm;

architecture Sim of tb_railway_crossing_fsm is
    component railway_crossing_fsm
        Port (
            clk       : in  STD_LOGIC;
            rst       : in  STD_LOGIC;
            A         : in  STD_LOGIC;
            B         : in  STD_LOGIC;
            Lampu_Bel : out STD_LOGIC;
            Palang    : out STD_LOGIC;
            state_out : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    signal clk       : STD_LOGIC := '0';
    signal rst       : STD_LOGIC := '0';
    signal A         : STD_LOGIC := '0';
    signal B         : STD_LOGIC := '0';
    signal Lampu_Bel : STD_LOGIC;
    signal Palang    : STD_LOGIC;
    signal state_out : STD_LOGIC_VECTOR(2 downto 0);

    constant CLK_PERIOD : time := 10 ns;
begin

    uut: railway_crossing_fsm
        port map (
            clk       => clk,
            rst       => rst,
            A         => A,
            B         => B,
            Lampu_Bel => Lampu_Bel,
            Palang    => Palang,
            state_out => state_out
        );

    -- Pembangkit sinyal Clock
    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD/2;
        clk <= '1';
        wait for CLK_PERIOD/2;
    end process;

    -- Skenario Pengujian Input
    stim_proc: process
    begin
        -- Reset awal ke S0 (000)
        rst <= '1';
        wait for 20 ns;
        rst <= '0';
        wait for 10 ns;

        A <= '1'; B <= '1';
        wait for 40 ns;

        A <= '0'; B <= '0';
        wait for 30 ns;

        A <= '1'; B <= '0';
        wait for 30 ns;

        A <= '0'; B <= '0';
        wait for 10 ns;

        A <= '1'; B <= '0';
        wait for 30 ns;

        A <= '0'; B <= '0';
        wait for 30 ns;

        wait;
    end process;

end Sim;
