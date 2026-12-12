library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity railway_crossing_fsm is
    Port (
        clk       : in  STD_LOGIC;
        rst       : in  STD_LOGIC; -- Reset aktif tinggi (kembali ke S0)
        A         : in  STD_LOGIC; -- Sensor Kereta (1 = Dekat, 0 = Jauh)
        B         : in  STD_LOGIC; -- Sensor Kepadatan (1 = Ramai, 0 = Sepi)
        Lampu_Bel : out STD_LOGIC; -- Output 1: Lampu/Bel Peringatan (1 = Nyala, 0 = Mati)
        Palang    : out STD_LOGIC; -- Output 2: Palang Pintu (1 = Tutup, 0 = Buka)
        state_out : out STD_LOGIC_VECTOR(2 downto 0) -- Opsional: untuk memantau Q2 Q1 Q0
    );
end railway_crossing_fsm;

architecture Behavioral of railway_crossing_fsm is
    -- Pengkodean 5 State (Q2 Q1 Q0)
    constant S0_BUKA_TENANG     : STD_LOGIC_VECTOR(2 downto 0) := "000";
    constant S1_BEL_TUTUP       : STD_LOGIC_VECTOR(2 downto 0) := "001";
    constant S2_PALANG_TURUN    : STD_LOGIC_VECTOR(2 downto 0) := "010";
    constant S3_KERETA_LEWAT    : STD_LOGIC_VECTOR(2 downto 0) := "011";
    constant S4_BUKA_DENGAN_BEL : STD_LOGIC_VECTOR(2 downto 0) := "100";

    signal current_state, next_state : STD_LOGIC_VECTOR(2 downto 0);
begin

    process(clk, rst)
    begin
        if rst = '1' then
            current_state <= S0_BUKA_TENANG;
        elsif rising_edge(clk) then
            current_state <= next_state;
        end if;
    end process;

    process(current_state, A, B)
    begin
        case current_state is
            when S0_BUKA_TENANG =>
                if A = '0' then
                    next_state <= S0_BUKA_TENANG;
                elsif (A = '1' and B = '1') then
                    next_state <= S1_BEL_TUTUP;
                else
                    next_state <= S2_PALANG_TURUN;
                end if;

            when S1_BEL_TUTUP =>
                if A = '0' then
                    next_state <= S0_BUKA_TENANG;
                else
                    next_state <= S2_PALANG_TURUN;
                end if;

            when S2_PALANG_TURUN =>
                next_state <= S3_KERETA_LEWAT;

            when S3_KERETA_LEWAT =>
                if A = '1' then
                    next_state <= S3_KERETA_LEWAT;
                else
                    next_state <= S4_BUKA_DENGAN_BEL;
                end if;

            when S4_BUKA_DENGAN_BEL =>
                if A = '0' then
                    next_state <= S0_BUKA_TENANG;
                elsif (A = '1' and B = '0') then
                    next_state <= S2_PALANG_TURUN;
                else
                    next_state <= S1_BEL_TUTUP;
                end if;

            when others =>
                next_state <= S0_BUKA_TENANG;
        end case;
    end process;

    process(current_state)
    begin
        case current_state is
            when S0_BUKA_TENANG =>
                Lampu_Bel <= '0';
                Palang    <= '0';
            when S1_BEL_TUTUP =>
                Lampu_Bel <= '1';
                Palang    <= '0';
            when S2_PALANG_TURUN =>
                Lampu_Bel <= '1';
                Palang    <= '1';
            when S3_KERETA_LEWAT =>
                Lampu_Bel <= '0';
                Palang    <= '1';
            when S4_BUKA_DENGAN_BEL =>
                Lampu_Bel <= '1';
                Palang    <= '0';
            when others =>
                Lampu_Bel <= '0';
                Palang    <= '0';
        end case;
    end process;

    state_out <= current_state;

end Behavioral;
