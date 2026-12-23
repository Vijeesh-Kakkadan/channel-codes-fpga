-- (7,3) Reed-Solomon encoder over GF(8), primitive polynomial p(x) = 1 + x + x^3
-- Generator polynomial g(X) = a^3 + a^1 X + a^0 X^2 + a^3 X^3 + X^4
-- BTech final year project, Vidya Academy of Science and Technology, 2018
-- Note: uses a GF(8) multiplier component called multiply_enc, which was not printed in the report.

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity rs_enc is
  PORT ( data_out         : out STD_LOGIC_VECTOR (2 downto 0);
          valid_out       : out STD_LOGIC;
          data_in         : in STD_LOGIC_VECTOR (2 downto 0);
          enable           : in STD_LOGIC;
          first_byte_in   : in STD_LOGIC;
          data_present    : in STD_LOGIC;
          clk               : in STD_LOGIC;
          reset             : in STD_LOGIC);
end rs_enc;

architecture Behavioral of rs_enc is
COMPONENT multiply_enc
  PORT ( cc : OUT STD_LOGIC_VECTOR(2 DOWNTO 0);
         aa : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
         bb : IN STD_LOGIC_VECTOR(2 DOWNTO 0) );
END component;

SIGNAL scale0, scale1, scale2, scale3   : std_logic_vector(2 DOWNTO 0);
SIGNAL mem0, mem1, mem2, mem3           : std_logic_vector(2 DOWNTO 0);
SIGNAL feedback, data_in1               : std_logic_vector(2 DOWNTO 0);
signal data_present1, enable1            : std_logic;
signal first_byte_in1, enable2           : std_logic;
signal genin0, genin1, genin2, genin3    : std_logic_vector(2 DOWNTO 0) ;

begin
        genin0<="110";
        genin1<="010";
        genin2<="100";
        genin3<="110";

m0 : multiply_enc
PORT MAP (cc => scale0,
            bb => genin0,
            aa => feedback);

m1 : multiply_enc
PORT MAP (cc => scale1,
             bb => genin1,
            aa => feedback);
m2 : multiply_enc
PORT MAP (cc => scale2,
             bb => genin2,
             aa => feedback);

m3 : multiply_enc
PORT MAP (cc => scale3,
             bb => genin3,
            aa => feedback);

PROCESS (clk, reset)
BEGIN
      IF ( reset = '1') THEN
                mem0 <= "000";
                mem1 <= "000";
                mem2 <= "000";
                mem3 <= "000";
      ELSIF (clk'EVENT AND clk = '1') THEN
                if first_byte_in1 = '1' then
                          mem3 <= scale3;
                          mem2 <= scale2;
                          mem1 <= scale1;
                          mem0 <= scale0;
                ELSif (enable1) = '1' THEN
                          mem3 <= mem2 XOR scale3;
                          mem2 <= mem1 XOR scale2;
                          mem1 <= mem0 XOR scale1;
                          mem0 <= scale0;
                END IF;
      END IF;
END PROCESS;

process(clk, reset)
begin
        if reset = '1' then
                  first_byte_in1 <= '0';
                  data_present1 <= '0';
                  enable1       <= '0';
                  enable2       <= '0';
                  data_in1       <= (others => '0');
        elsif clk = '1' and clk'event then
                  first_byte_in1 <= first_byte_in;
                  data_present1 <= data_present;
                  enable1       <= enable;
                  enable2       <= enable1;
                  data_in1       <= data_in;
end if;
end process;
feedback <= data_in1   when (first_byte_in1 = '1')
else
     (data_in1 XOR mem3) when ((data_present1 and (enable1)) = '1')
else "000";

PROCESS (clk, reset)
BEGIN
       if reset = '1' then
                 data_out <= (others => '0');
                 valid_out <= '0';
       elsif clk = '1' and clk'event then
                 if (enable1) = '1' then
                          IF (data_present1 = '0') THEN
                                   data_out <= mem3;
                                   valid_out <= '1';
                          else
                                    data_out <= data_in1;
                                    valid_out <= '1';
                          END IF;
                 else
                          data_out <= (others => '0');
                          valid_out <= '0';
                 end if;
       end if;
END PROCESS;
end Behavioral;
