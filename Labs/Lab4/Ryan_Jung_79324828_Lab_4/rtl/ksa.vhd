library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ksa is
  port(
    CLOCK_50 : in  std_logic;  -- Clock pin
    KEY      : in  std_logic_vector(3 downto 0);  -- push button switches
    SW       : in  std_logic_vector(9 downto 0);  -- slider switches
    LEDR     : out std_logic_vector(9 downto 0);  -- red lights
    HEX0     : out std_logic_vector(6 downto 0);
    HEX1     : out std_logic_vector(6 downto 0);
    HEX2     : out std_logic_vector(6 downto 0);
    HEX3     : out std_logic_vector(6 downto 0);
    HEX4     : out std_logic_vector(6 downto 0);
    HEX5     : out std_logic_vector(6 downto 0)
  );
end ksa;

architecture rtl of ksa is
  COMPONENT SevenSegmentDisplayDecoder IS
    PORT (
      ssOut : OUT STD_LOGIC_VECTOR (6 DOWNTO 0);
      nIn   : IN  STD_LOGIC_VECTOR (3 DOWNTO 0)
    );
  END COMPONENT;

  component init_s_array
    port (
      clk     : in  std_logic;
      reset_n : in  std_logic;
      done    : out std_logic;
      address : out std_logic_vector(7 downto 0);
      data    : out std_logic_vector(7 downto 0);
      wren    : out std_logic
    );
  end component;

  component rc4_shuffle
    port (
      clk     : in  std_logic;
      reset_n : in  std_logic;
      start   : in  std_logic;
      key_sw  : in  std_logic_vector(9 downto 0);
      done    : out std_logic;
      address : out std_logic_vector(7 downto 0);
      data    : out std_logic_vector(7 downto 0);
      wren    : out std_logic;
      q       : in  std_logic_vector(7 downto 0)
    );
  end component;

  component s_memory
    port (
      address : in  std_logic_vector(7 downto 0);
      clock   : in  std_logic;
      data    : in  std_logic_vector(7 downto 0);
      wren    : in  std_logic;
      q       : out std_logic_vector(7 downto 0)
    );
  end component;

  -- Signals
  signal clk, reset_n        : std_logic;
  signal init_done           : std_logic;
  signal shuffle_done        : std_logic;
  signal shuffle_start       : std_logic := '0';
  signal shuffle_start_reg   : std_logic := '0';
  signal use_shuffle         : std_logic := '0';

  signal init_addr           : std_logic_vector(7 downto 0);
  signal init_data           : std_logic_vector(7 downto 0);
  signal init_wren           : std_logic;

  signal shuffle_addr        : std_logic_vector(7 downto 0);
  signal shuffle_data        : std_logic_vector(7 downto 0);
  signal shuffle_wren        : std_logic;

  signal s_addr              : std_logic_vector(7 downto 0);
  signal s_data              : std_logic_vector(7 downto 0);
  signal s_wren              : std_logic;
  signal s_q                 : std_logic_vector(7 downto 0);

begin

  clk     <= CLOCK_50;
  reset_n <= KEY(3);

  -- Controlled shuffle_start pulse and FSM ownership tracking
  process(clk)
  begin
    if rising_edge(clk) then
      if reset_n = '0' then
        shuffle_start     <= '0';
        shuffle_start_reg <= '0';
        use_shuffle       <= '0';
      elsif init_done = '1' and shuffle_done = '0' and shuffle_start_reg = '0' then
        shuffle_start     <= '1';
        shuffle_start_reg <= '1';
        use_shuffle       <= '1';
      else
        shuffle_start <= '0';
      end if;
    end if;
  end process;

  -- INIT FSM: s[i] := i
  INIT_FSM : init_s_array
    port map (
      clk     => clk,
      reset_n => reset_n,
      done    => init_done,
      address => init_addr,
      data    => init_data,
      wren    => init_wren
    );

  -- SHUFFLE FSM: RC4 KSA loop
  SHUFFLE_FSM : rc4_shuffle
    port map (
      clk     => clk,
      reset_n => reset_n,
      start   => shuffle_start,
      key_sw  => SW,
      done    => shuffle_done,
      address => shuffle_addr,
      data    => shuffle_data,
      wren    => shuffle_wren,
      q       => s_q
    );

  -- Memory Arbiter: selects INIT or SHUFFLE FSM
  s_addr <= init_addr  when use_shuffle = '0' else shuffle_addr;
  s_data <= init_data  when use_shuffle = '0' else shuffle_data;
  s_wren <= init_wren  when use_shuffle = '0' else shuffle_wren;

  S_MEM : s_memory
    port map (
      address => s_addr,
      clock   => clk,
      data    => s_data,
      wren    => s_wren,
      q       => s_q
    );

  -- Debug LEDs
  LEDR(0) <= init_done;
  LEDR(1) <= shuffle_done;
  LEDR(9 downto 2) <= s_q;

  -- Disable HEX displays for now
  HEX0 <= "1111111";
  HEX1 <= "1111111";
  HEX2 <= "1111111";
  HEX3 <= "1111111";
  HEX4 <= "1111111";
  HEX5 <= "1111111";

end RTL;
